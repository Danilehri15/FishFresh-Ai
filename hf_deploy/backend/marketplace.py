"""Fish marketplace for approved fish shops.

Only approved shops can list fish: a user applies for a shop (with CNIC), an
admin approves it, then the shop can post listings. Buyers contact sellers directly (call / WhatsApp) - there is no in-app ordering.
The seller can send the listing photo to the AI ("Verify freshness with AI"),
which stores the species, freshness and shelf-life result as a badge on the
listing. Buyers can also check any listed fish with the AI; their result is
shown only to them and saved in their own scan history, never on the listing.

Free shops: up to 3 active listings, each live 3 days.
Premium shops: unlimited listings, live 7 days, and they can mark up to 2 of
them as Top listings (shown first with a Top badge). Top only counts while the
owner is still Premium.

Shop owners must upload their CNIC (front, then back). The images are stored
AES-256-GCM encrypted in market_shop_cnic, never returned by public endpoints,
and only an admin can view them (to verify the owner before approving a shop).

Collections: market_shops, market_listings, market_photos, market_shop_cnic.
"""
import hashlib
import io
import os
import re
import threading
import uuid
from datetime import datetime, timedelta, timezone
from pathlib import Path
from typing import Any, Dict, List, Optional

from fastapi import APIRouter, File, Form, Header, HTTPException, Query, UploadFile
from fastapi.responses import Response
from PIL import Image
from pydantic import BaseModel
from cryptography.hazmat.primitives.ciphers.aead import AESGCM

from backend.services.ai_engine import SPECIES_METADATA_MAP
from backend.services.market_price_service import MarketPriceService, current_market_data

market_prices = MarketPriceService()

CITIES = ["Islamabad", "Rawalpindi", "Lahore", "Karachi"]
CITY_PRICE_KEY = {"islamabad": "islamabad_market_pkr", "rawalpindi": "islamabad_market_pkr",
                  "lahore": "lahore_market_pkr", "karachi": "karachi_harbour_pkr"}
FREE_ACTIVE_LISTINGS = 3
MAX_TOP_LISTINGS = 2  # premium shops only
FREE_LISTING_DAYS = 3
PREMIUM_LISTING_DAYS = 7
MAX_PHOTO_BYTES = 8 * 1024 * 1024
DEMO_DIR = Path(__file__).resolve().parent.parent / "marketplace_demo"
CNIC_SIDES = ("front", "back")


def _cnic_key() -> Optional[bytes]:
    """256-bit key from CNIC_ENCRYPTION_KEY (or, if unset, ADMIN_TOKEN_SECRET)."""
    secret = os.getenv("CNIC_ENCRYPTION_KEY") or os.getenv("ADMIN_TOKEN_SECRET")
    return hashlib.sha256(f"fishfresh-cnic|{secret}".encode()).digest() if secret else None


def encrypt_cnic(data: bytes, aad: bytes) -> Dict[str, bytes]:
    key = _cnic_key()
    if key is None:
        raise HTTPException(status_code=503,
                            detail="ID uploads are not configured on the server yet (set CNIC_ENCRYPTION_KEY).")
    nonce = os.urandom(12)
    return {"nonce": nonce, "data": AESGCM(key).encrypt(nonce, data, aad)}


def decrypt_cnic(doc: Dict[str, Any], aad: bytes) -> bytes:
    key = _cnic_key()
    if key is None:
        raise HTTPException(status_code=503, detail="CNIC key is not configured on the server.")
    try:
        return AESGCM(key).decrypt(bytes(doc["nonce"]), bytes(doc["data"]), aad)
    except Exception:
        raise HTTPException(status_code=500, detail="Could not decrypt this CNIC (was the key changed?).")


def compress_id_photo(data: bytes) -> bytes:
    """Keep CNIC photos readable (1400 px) but small."""
    with Image.open(io.BytesIO(data)) as im:
        im = im.convert("RGB")
        im.thumbnail((1400, 1400))
        buf = io.BytesIO()
        im.save(buf, "JPEG", quality=88)
        return buf.getvalue()


SHOP_REQUIRED_MSG = ("Only approved shops can list fish. Open a shop from 'My Shop & Listings' "
                     "and you can start listing once an admin approves it.")

PHONE_RE = re.compile(r"^\+?[0-9][0-9 \-]{8,16}$")


def _now():
    return datetime.now(timezone.utc)


def _utc(dt):
    if isinstance(dt, datetime) and dt.tzinfo is None:
        return dt.replace(tzinfo=timezone.utc)
    return dt


def _iso(dt):
    dt = _utc(dt)
    return dt.isoformat() if isinstance(dt, datetime) else None


def species_name(key: str) -> str:
    if key == "other":
        return "Other fish"
    return SPECIES_METADATA_MAP.get(key, {}).get("display_name", key.replace("_", " ").title())


def price_check(species: str, city: str, price: float) -> Optional[Dict[str, Any]]:
    """Compare an asking price with the live market data for that species and city."""
    item = next((m for m in current_market_data() if m["species_id"] == species), None)
    if not item:
        return None
    lo, hi = item["fair_price_min"], item["fair_price_max"]
    market = item.get(CITY_PRICE_KEY.get(city.lower(), "islamabad_market_pkr"), item["retail_avg_pkr"])
    if price < lo:
        label, level = "Great deal", "good"
    elif price <= hi:
        label, level = "Fair price", "fair"
    else:
        label, level = "Above market", "high"
    return {"label": label, "level": level, "fair_min": lo, "fair_max": hi, "market_price": market}


def compress_photo(data: bytes) -> bytes:
    with Image.open(io.BytesIO(data)) as im:
        im = im.convert("RGB")
        im.thumbnail((800, 800))
        buf = io.BytesIO()
        im.save(buf, "JPEG", quality=82)
        return buf.getvalue()


def ai_check_from_prediction(result: Dict[str, Any], listed_species: str) -> Dict[str, Any]:
    """Turn AIEngine.predict() output into the badge stored on a listing."""
    if result.get("status") != "SUCCESS":
        return {"status": "not_fish", "checked_at": _now(),
                "message": result.get("photo_note") or "Our AI could not find a clear whole fish in this photo."}
    sd, fd = result["species_detection"], result["freshness_detection"]
    sl = result.get("shelf_life_estimation") or {}
    fresh_pct = float(fd["freshness_probability"]) * 100
    unknown = bool(sd.get("is_unknown_species"))
    return {
        "status": "verified",
        "checked_at": _now(),
        "species": sd["predicted_species"],
        "species_name": "Unknown species" if unknown else sd["display_name"],
        "species_confidence": sd["confidence_percent"],
        "unknown_species": unknown,
        "species_match": (not unknown) and listed_species in (sd["predicted_species"], "other"),
        "freshness": fd["status"],
        "fresh_score": round(float(fresh_pct), 1),
        "shelf_life_days": sl.get("storage_refrigerated_days"),
        "quality_grade": fd.get("quality_grade", ""),
    }


class ShopForm:
    def __init__(self, user_id, name, city, area, address, latitude, longitude, phone, whatsapp, description):
        self.user_id, self.name, self.city, self.area, self.address = user_id, name, city, area, address
        self.latitude, self.longitude, self.phone = latitude, longitude, phone
        self.whatsapp, self.description = whatsapp, description


class UserOnlyRequest(BaseModel):
    user_id: str


class TopRequest(BaseModel):
    user_id: str
    top: bool


class AiCheckRequest(BaseModel):
    user_id: str = ""  # optional: buyers may check without logging in


class ListingStatusRequest(BaseModel):
    user_id: str
    status: str  # active | sold | removed


class ShopStatusRequest(BaseModel):
    status: str  # approved | rejected | suspended
    reason: str = ""


class MarketplaceService:
    def __init__(self, cloud_db, ai_engine):
        self.cloud_db = cloud_db
        self.ai = ai_engine
        self._ai_lock = threading.Lock()

    @property
    def db(self):
        return self.cloud_db.db

    def ensure_indexes(self):
        try:
            self.db.market_listings.create_index("listing_id", unique=True)
            self.db.market_listings.create_index([("status", 1), ("city", 1)])
            self.db.market_shops.create_index("shop_id", unique=True)
            self.db.market_photos.create_index("listing_id", unique=True)
            self.db.market_shop_cnic.create_index([("shop_id", 1), ("side", 1)], unique=True)
        except Exception as e:
            print(f"[Market] index notice: {e}")

    # ---------- helpers ----------

    def require_db(self):
        if self.db is None:
            raise HTTPException(status_code=503, detail="Marketplace is offline (database not connected).")

    def require_user(self, user_id: str) -> Dict[str, Any]:
        self.require_db()
        user = self.db.users.find_one({"user_id": user_id}) if user_id else None
        if not user:
            raise HTTPException(status_code=401, detail="Please log in to use the marketplace.")
        if user.get("disabled"):
            raise HTTPException(status_code=403, detail="This account has been disabled by an administrator.")
        return user

    def is_premium(self, user_id: str) -> bool:
        info = self.cloud_db.get_effective_plan(user_id)
        return bool(info and info["plan"] == "PREMIUM")

    def limits(self, user_id: str) -> Dict[str, Any]:
        """max_active is None for premium (unlimited)."""
        premium = self.is_premium(user_id)
        live = {"owner_id": user_id, "status": "active", "expires_at": {"$gt": _now()}}
        return {
            "premium": premium,
            "max_active": None if premium else FREE_ACTIVE_LISTINGS,
            "listing_days": PREMIUM_LISTING_DAYS if premium else FREE_LISTING_DAYS,
            "active": self.db.market_listings.count_documents(live),
            "max_top": MAX_TOP_LISTINGS if premium else 0,
            "top": self.db.market_listings.count_documents({**live, "featured": True}) if premium else 0,
        }

    def check_can_add(self, lim: Dict[str, Any]):
        if lim["max_active"] is not None and lim["active"] >= lim["max_active"]:
            raise HTTPException(
                status_code=403,
                detail=f"Free shops can have {lim['max_active']} active listings. Mark one as sold or "
                       f"upgrade to Premium for unlimited listings.")

    def top_owners(self, docs) -> set:
        """Owners whose Top flag still counts (Premium now). Starter shops keep theirs."""
        owners = {d.get("owner_id") for d in docs if d.get("featured") and d.get("owner_id")}
        return {o for o in owners if self.is_premium(o)}

    def is_top(self, d: Dict[str, Any], premium_owners: Optional[set] = None) -> bool:
        if not d.get("featured"):
            return False
        if d.get("is_demo"):
            return True
        if premium_owners is None:
            premium_owners = self.top_owners([d])
        return d.get("owner_id") in premium_owners

    def _active_filter(self) -> Dict[str, Any]:
        """Listings buyers can see: active, not expired, and from an approved shop
        (a suspended shop's listings lose their shop_id and disappear)."""
        return {"status": "active", "shop_id": {"$ne": None},
                "$or": [{"expires_at": None}, {"expires_at": {"$gt": _now()}}]}

    def approved_shop(self, user_id: str) -> Dict[str, Any]:
        shop = self.db.market_shops.find_one({"owner_id": user_id, "status": "approved"})
        if not shop:
            raise HTTPException(status_code=403, detail=SHOP_REQUIRED_MSG)
        return shop

    def listing_json(self, d: Dict[str, Any], viewer: Optional[str] = None,
                     premium_owners: Optional[set] = None) -> Dict[str, Any]:
        ai = d.get("ai_check")
        if ai:
            ai = {**ai, "checked_at": _iso(ai.get("checked_at"))}
        expires = _utc(d.get("expires_at"))
        status = d.get("status", "active")
        if status == "active" and expires and expires <= _now():
            status = "expired"
        return {
            "listing_id": d["listing_id"],
            "species": d["species"],
            "species_name": species_name(d["species"]),
            "title": d.get("title") or species_name(d["species"]),
            "price_per_kg": d["price_per_kg"],
            "quantity_kg": d["quantity_kg"],
            "city": d["city"],
            "area": d.get("area", ""),
            "phone": d.get("phone", ""),
            "whatsapp": d.get("whatsapp", False),
            "description": d.get("description", ""),
            "seller_name": d.get("seller_name", ""),
            "shop_id": d.get("shop_id"),
            "shop_name": d.get("shop_name"),
            "featured": self.is_top(d, premium_owners),
            "is_demo": bool(d.get("is_demo")),
            "status": status,
            "created_at": _iso(d.get("created_at")),
            "expires_at": _iso(expires),
            "photo_url": f"/api/market/listings/{d['listing_id']}/photo",
            "ai_check": ai,
            "price_check": price_check(d["species"], d["city"], d["price_per_kg"]),
            "is_mine": bool(viewer) and d.get("owner_id") == viewer,
        }

    def shop_json(self, s: Dict[str, Any], admin: bool = False) -> Dict[str, Any]:
        out = {
            "shop_id": s["shop_id"],
            "name": s["name"],
            "city": s["city"],
            "area": s.get("area", ""),
            "address": s.get("address", ""),
            "latitude": s["latitude"],
            "longitude": s["longitude"],
            "phone": s.get("phone", ""),
            "whatsapp": s.get("whatsapp", False),
            "description": s.get("description", ""),
            "status": s.get("status", "pending"),
            "is_demo": bool(s.get("is_demo")),
            "premium": bool(s.get("premium")) or (bool(s.get("owner_id")) and not s.get("is_demo")
                                                    and self.is_premium(s["owner_id"])),
            "created_at": _iso(s.get("created_at")),
            "reviewed_at": _iso(s.get("reviewed_at")),
            "reject_reason": s.get("reject_reason", ""),
            "active_listings": self.db.market_listings.count_documents(
                {**self._active_filter(), "shop_id": s["shop_id"]}),
        }
        if admin:
            owner = self.db.users.find_one({"user_id": s.get("owner_id")}, {"email": 1, "name": 1}) or {}
            out["owner_email"] = owner.get("email", "starter shop" if s.get("is_demo") else "")
            out["owner_name"] = owner.get("name", "")
            out["reviewed_by"] = s.get("reviewed_by", "")
            out["cnic_sides"] = sorted(d["side"] for d in self.db.market_shop_cnic.find(
                {"shop_id": s["shop_id"]}, {"side": 1}))
        return out

    def run_ai_check(self, listing: Dict[str, Any]) -> Dict[str, Any]:
        photo = self.photo_bytes(listing)
        if not photo:
            raise HTTPException(status_code=400, detail="This listing has no photo to check.")
        with self._ai_lock:  # TensorFlow models are shared; one check at a time
            result = self.ai.predict(photo, filename=f"{listing['listing_id']}.jpg")
        check = ai_check_from_prediction(result, listing["species"])
        self.db.market_listings.update_one({"listing_id": listing["listing_id"]},
                                           {"$set": {"ai_check": check}})
        return check

    def photo_bytes(self, listing: Dict[str, Any]) -> Optional[bytes]:
        if listing.get("demo_photo"):
            p = DEMO_DIR / listing["demo_photo"]
            return p.read_bytes() if p.exists() else None
        doc = self.db.market_photos.find_one({"listing_id": listing["listing_id"]})
        return bytes(doc["data"]) if doc else None


def build_marketplace_router(cloud_db, ai_engine, require_admin):
    svc = MarketplaceService(cloud_db, ai_engine)
    router = APIRouter(tags=["marketplace"])

    # ---------------- public ----------------

    @router.get("/api/market/meta")
    def market_meta():
        return {
            "cities": CITIES,
            "species": [{"id": k, "name": species_name(k)} for k in SPECIES_METADATA_MAP] +
                       [{"id": "other", "name": "Other fish"}],
            "free_active_listings": FREE_ACTIVE_LISTINGS,
            "premium_active_listings": None,  # unlimited
            "premium_top_listings": MAX_TOP_LISTINGS,
            "free_listing_days": FREE_LISTING_DAYS,
            "premium_listing_days": PREMIUM_LISTING_DAYS,
        }

    @router.get("/api/market/listings")
    def list_listings(city: str = "all", species: str = "all", verified_only: bool = False,
                      sort: str = "featured", user_id: str = "", shop_id: str = ""):
        svc.require_db()
        q = svc._active_filter()
        if city != "all":
            q["city"] = city
        if species != "all":
            q["species"] = species
        if verified_only:
            q["ai_check.status"] = "verified"
        if shop_id:
            q["shop_id"] = shop_id
        docs = list(cloud_db.db.market_listings.find(q).sort("created_at", -1).limit(300))
        if sort == "price_low":
            docs.sort(key=lambda d: d["price_per_kg"])
        elif sort == "price_high":
            docs.sort(key=lambda d: -d["price_per_kg"])
        elif sort == "freshest":
            docs.sort(key=lambda d: -((d.get("ai_check") or {}).get("fresh_score") or -1))
        premium_owners = svc.top_owners(docs)
        if sort == "featured":  # Top listings first, newest first within each group
            docs.sort(key=lambda d: not svc.is_top(d, premium_owners))
        items = [svc.listing_json(d, user_id, premium_owners) for d in docs]
        return {"total": len(items), "listings": items}

    @router.get("/api/market/listings/{listing_id}")
    def get_listing(listing_id: str, user_id: str = ""):
        svc.require_db()
        d = cloud_db.db.market_listings.find_one({"listing_id": listing_id})
        if not d or d.get("status") == "removed":
            raise HTTPException(status_code=404, detail="Listing not found.")
        cloud_db.db.market_listings.update_one({"listing_id": listing_id}, {"$inc": {"views": 1}})
        return svc.listing_json(d, user_id)

    @router.get("/api/market/listings/{listing_id}/photo")
    def listing_photo(listing_id: str):
        svc.require_db()
        d = cloud_db.db.market_listings.find_one({"listing_id": listing_id})
        data = svc.photo_bytes(d) if d else None
        if not data:
            raise HTTPException(status_code=404, detail="No photo.")
        return Response(content=data, media_type="image/jpeg",
                        headers={"Cache-Control": "public, max-age=86400"})

    @router.get("/api/market/shops")
    def list_shops(city: str = "all"):
        svc.require_db()
        q: Dict[str, Any] = {"status": "approved"}
        if city != "all":
            q["city"] = city
        shops = [svc.shop_json(s) for s in cloud_db.db.market_shops.find(q)]
        shops.sort(key=lambda s: (not s["premium"], s["name"]))
        return {"total": len(shops), "shops": shops}

    @router.get("/api/market/shops/{shop_id}")
    def get_shop(shop_id: str, user_id: str = ""):
        svc.require_db()
        s = cloud_db.db.market_shops.find_one({"shop_id": shop_id})
        if not s or (s.get("status") != "approved" and s.get("owner_id") != user_id):
            raise HTTPException(status_code=404, detail="Shop not found.")
        docs = cloud_db.db.market_listings.find({**svc._active_filter(), "shop_id": shop_id}).sort("created_at", -1)
        return {"shop": svc.shop_json(s), "listings": [svc.listing_json(d, user_id) for d in docs]}

    # ---------------- sellers ----------------

    @router.post("/api/market/listings")
    async def create_listing(
        user_id: str = Form(...), species: str = Form(...), price_per_kg: float = Form(...),
        quantity_kg: float = Form(...), description: str = Form(""),
        verify_with_ai: bool = Form(False), top: bool = Form(False), file: UploadFile = File(...),
    ):
        # Only fish details come from the form; city, area, phone and WhatsApp
        # are the approved shop's own details.
        svc.require_user(user_id)
        shop = svc.approved_shop(user_id)
        if species != "other" and species not in SPECIES_METADATA_MAP:
            raise HTTPException(status_code=400, detail="Unknown species.")
        if not 50 <= price_per_kg <= 20000:
            raise HTTPException(status_code=400, detail="Price must be between Rs. 50 and Rs. 20,000 per kg.")
        if not 0.5 <= quantity_kg <= 2000:
            raise HTTPException(status_code=400, detail="Quantity must be between 0.5 and 2,000 kg.")
        lim = svc.limits(user_id)
        svc.check_can_add(lim)
        if top and not lim["premium"]:
            raise HTTPException(status_code=403, detail="Top listings are a Premium feature.")
        if top and lim["top"] >= lim["max_top"]:
            raise HTTPException(status_code=403,
                                detail=f"You already have {lim['max_top']} Top listings. Remove one first.")
        raw = await file.read()
        if not raw or len(raw) > MAX_PHOTO_BYTES:
            raise HTTPException(status_code=400, detail="Please attach a photo smaller than 8 MB.")
        try:
            photo = compress_photo(raw)
        except Exception:
            raise HTTPException(status_code=400, detail="That file is not a valid image.")

        now = _now()
        doc = {
            "listing_id": uuid.uuid4().hex[:12],
            "owner_id": user_id,
            "seller_name": shop["name"],
            "shop_id": shop["shop_id"],
            "shop_name": shop["name"],
            "species": species,
            "price_per_kg": round(float(price_per_kg)),
            "quantity_kg": round(float(quantity_kg), 1),
            "city": shop["city"],
            "area": shop.get("area", ""),
            "phone": shop.get("phone", ""),
            "whatsapp": bool(shop.get("whatsapp")),
            "description": description.strip()[:300],
            "featured": bool(top),
            "is_demo": False,
            "status": "active",
            "created_at": now,
            "expires_at": now + timedelta(days=lim["listing_days"]),
            "ai_check": None,
            "views": 0,
        }
        cloud_db.db.market_listings.insert_one(doc)
        cloud_db.db.market_photos.insert_one({"listing_id": doc["listing_id"], "data": photo,
                                              "content_type": "image/jpeg"})
        if verify_with_ai:
            doc["ai_check"] = svc.run_ai_check(doc)
        return svc.listing_json(doc, user_id)

    @router.post("/api/market/listings/{listing_id}/ai-check")
    def verify_listing(listing_id: str, payload: AiCheckRequest):
        """Seller's own check: runs the AI on the listing photo and saves the
        result as the listing's badge. Only the owner can do this."""
        svc.require_user(payload.user_id)
        d = cloud_db.db.market_listings.find_one({"listing_id": listing_id})
        if not d or d.get("status") == "removed" or d.get("owner_id") != payload.user_id:
            raise HTTPException(status_code=404, detail="Listing not found.")
        svc.run_ai_check(d)
        return svc.listing_json(cloud_db.db.market_listings.find_one({"listing_id": listing_id}), payload.user_id)

    @router.post("/api/market/listings/{listing_id}/buyer-check")
    def buyer_check(listing_id: str, payload: AiCheckRequest):
        """Anyone checks a listed fish with the AI, as often as they like.

        The result is NOT saved on the listing: it is returned to this user only
        and, for a logged-in user, saved in their own scan history.
        """
        svc.require_db()
        d = cloud_db.db.market_listings.find_one({**svc._active_filter(), "listing_id": listing_id})
        if not d:
            raise HTTPException(status_code=404, detail="Listing not found.")
        photo = svc.photo_bytes(d)
        if not photo:
            raise HTTPException(status_code=400, detail="This listing has no photo to check.")
        with svc._ai_lock:
            result = svc.ai.predict(photo, filename=f"{d.get('shop_name') or 'Market'} listing.jpg")
        if result.get("status") == "SUCCESS":
            sd = result["species_detection"]
            if not sd.get("is_unknown_species"):
                # compare with what this shop is asking, not a typical price
                result["market_price_info"] = market_prices.evaluate_fair_price(
                    species_id=sd["predicted_species"], asking_price_pkr=d["price_per_kg"],
                    city=d.get("city", "islamabad").lower())
        result["market_listing"] = {
            "listing_id": d["listing_id"], "shop_name": d.get("shop_name") or d.get("seller_name", ""),
            "species_listed": species_name(d["species"]), "price_per_kg": d["price_per_kg"],
        }
        saved = False
        user = cloud_db.db.users.find_one({"user_id": payload.user_id}) if payload.user_id else None
        if user and not user.get("disabled"):
            saved = bool(cloud_db.save_scan_history(payload.user_id, result))
        result.pop("_id", None)  # insert_one adds an ObjectId to the dict
        result["scanned_at"] = _iso(_now())
        return {"scan": result, "saved_to_history": saved}

    @router.post("/api/market/listings/{listing_id}/status")
    def set_listing_status(listing_id: str, payload: ListingStatusRequest):
        svc.require_user(payload.user_id)
        if payload.status not in ("active", "sold", "removed"):
            raise HTTPException(status_code=400, detail="Invalid status.")
        d = cloud_db.db.market_listings.find_one({"listing_id": listing_id})
        if not d or d.get("owner_id") != payload.user_id:
            raise HTTPException(status_code=404, detail="Listing not found.")
        update: Dict[str, Any] = {"status": payload.status}
        if payload.status == "active":  # relist: fresh expiry, counts against the limit
            shop = svc.approved_shop(payload.user_id)
            update.update({"shop_id": shop["shop_id"], "shop_name": shop["name"], "seller_name": shop["name"]})
            lim = svc.limits(payload.user_id)
            svc.check_can_add(lim)
            update["expires_at"] = _now() + timedelta(days=lim["listing_days"])
            update["featured"] = False  # pick Top again if wanted
        cloud_db.db.market_listings.update_one({"listing_id": listing_id}, {"$set": update})
        return {"success": True, "status": payload.status}

    @router.post("/api/market/listings/{listing_id}/top")
    def set_top(listing_id: str, payload: TopRequest):
        """Premium shops can mark up to MAX_TOP_LISTINGS active listings as Top."""
        svc.require_user(payload.user_id)
        d = cloud_db.db.market_listings.find_one({"listing_id": listing_id})
        if not d or d.get("owner_id") != payload.user_id or d.get("status") == "removed":
            raise HTTPException(status_code=404, detail="Listing not found.")
        if payload.top:
            lim = svc.limits(payload.user_id)
            if not lim["premium"]:
                raise HTTPException(status_code=403, detail="Top listings are a Premium feature.")
            if d.get("status") != "active":
                raise HTTPException(status_code=400, detail="Only an active listing can be a Top listing.")
            if not d.get("featured") and lim["top"] >= lim["max_top"]:
                raise HTTPException(status_code=403,
                                    detail=f"You can have {lim['max_top']} Top listings. Remove one first.")
        cloud_db.db.market_listings.update_one({"listing_id": listing_id}, {"$set": {"featured": payload.top}})
        return svc.listing_json(cloud_db.db.market_listings.find_one({"listing_id": listing_id}), payload.user_id)

    @router.get("/api/market/my")
    def my_market(user_id: str):
        svc.require_user(user_id)
        shop = cloud_db.db.market_shops.find_one({"owner_id": user_id})
        docs = cloud_db.db.market_listings.find({"owner_id": user_id, "status": {"$ne": "removed"}}) \
            .sort("created_at", -1).limit(100)
        return {"shop": svc.shop_json(shop) if shop else None,
                "can_list": bool(shop and shop.get("status") == "approved"),
                "listings": [svc.listing_json(d, user_id) for d in docs],
                "limits": svc.limits(user_id)}

    @router.post("/api/market/shops/apply")
    async def apply_shop(
        user_id: str = Form(...), name: str = Form(...), city: str = Form(...), area: str = Form(...),
        address: str = Form(""), latitude: float = Form(...), longitude: float = Form(...),
        phone: str = Form(...), whatsapp: bool = Form(True), description: str = Form(""),
        cnic_front: Optional[UploadFile] = File(None), cnic_back: Optional[UploadFile] = File(None),
    ):
        payload = ShopForm(user_id, name, city, area, address, latitude, longitude, phone, whatsapp, description)
        user = svc.require_user(payload.user_id)
        name = payload.name.strip()
        if len(name) < 3:
            raise HTTPException(status_code=400, detail="Shop name is too short.")
        if payload.city not in CITIES:
            raise HTTPException(status_code=400, detail="Please choose a supported city.")
        if not payload.area.strip():
            raise HTTPException(status_code=400, detail="Please enter the shop's area / market.")
        if not PHONE_RE.match(payload.phone.strip()):
            raise HTTPException(status_code=400, detail="Please enter a valid phone number.")
        if not (23 <= payload.latitude <= 37.5 and 60 <= payload.longitude <= 78):
            raise HTTPException(status_code=400, detail="Please set the shop location on the map (Pakistan).")
        existing = cloud_db.db.market_shops.find_one({"owner_id": payload.user_id})
        if existing and existing.get("status") in ("approved", "suspended"):
            raise HTTPException(status_code=409, detail="You already have a shop on Fish Fresh.")
        shop_id = existing["shop_id"] if existing else uuid.uuid4().hex[:12]

        # CNIC: both sides required on the first application; optional when updating one.
        have = {d["side"] for d in cloud_db.db.market_shop_cnic.find({"shop_id": shop_id}, {"side": 1})}
        uploads = {}
        for side, f in (("front", cnic_front), ("back", cnic_back)):
            raw = await f.read() if f is not None else b""
            if not raw:
                if side not in have:
                    raise HTTPException(status_code=400, detail=f"Please add a photo of the {side} of your CNIC.")
                continue
            if len(raw) > MAX_PHOTO_BYTES:
                raise HTTPException(status_code=400, detail=f"CNIC {side} photo must be smaller than 8 MB.")
            try:
                uploads[side] = compress_id_photo(raw)
            except Exception:
                raise HTTPException(status_code=400, detail=f"The CNIC {side} file is not a valid image.")
        for side, img in uploads.items():
            enc = encrypt_cnic(img, f"{shop_id}|{side}".encode())
            cloud_db.db.market_shop_cnic.update_one(
                {"shop_id": shop_id, "side": side},
                {"$set": {"owner_id": payload.user_id, "nonce": enc["nonce"], "data": enc["data"],
                          "content_type": "image/jpeg", "uploaded_at": _now()}},
                upsert=True)
        fields = {
            "owner_id": payload.user_id,
            "owner_name": user.get("name", ""),
            "name": name[:60],
            "city": payload.city,
            "area": payload.area.strip()[:60],
            "address": payload.address.strip()[:150],
            "latitude": payload.latitude,
            "longitude": payload.longitude,
            "phone": payload.phone.strip(),
            "whatsapp": payload.whatsapp,
            "description": payload.description.strip()[:300],
            "status": "pending",
            "reject_reason": "",
            "submitted_at": _now(),
        }
        if existing:
            cloud_db.db.market_shops.update_one({"_id": existing["_id"]}, {"$set": fields})
            shop = cloud_db.db.market_shops.find_one({"_id": existing["_id"]})
        else:
            shop = {"shop_id": shop_id, "created_at": _now(), "is_demo": False, **fields}
            cloud_db.db.market_shops.insert_one(shop)
        return svc.shop_json(shop)

    # ---------------- admin ----------------

    @router.get("/api/admin/market/shops")
    def admin_shops(authorization: Optional[str] = Header(None)):
        require_admin(authorization)
        shops = [svc.shop_json(s, admin=True) for s in cloud_db.db.market_shops.find().sort("created_at", -1)]
        order = {"pending": 0, "approved": 1, "suspended": 2, "rejected": 3}
        shops.sort(key=lambda s: order.get(s["status"], 9))
        listings = cloud_db.db.market_listings
        stats = {
            "pending_shops": sum(s["status"] == "pending" for s in shops),
            "approved_shops": sum(s["status"] == "approved" for s in shops),
            "active_listings": listings.count_documents(svc._active_filter()),
            "ai_verified_listings": listings.count_documents({**svc._active_filter(), "ai_check.status": "verified"}),
            "sellers": len(listings.distinct("owner_id", {"is_demo": False})),
            "demo_shops": sum(s["is_demo"] for s in shops),
        }
        return {"stats": stats, "shops": shops}

    @router.get("/api/admin/market/shops/{shop_id}/cnic/{side}")
    def admin_shop_cnic(shop_id: str, side: str, authorization: Optional[str] = Header(None)):
        admin = require_admin(authorization)
        if side not in CNIC_SIDES:
            raise HTTPException(status_code=404, detail="Unknown side.")
        doc = cloud_db.db.market_shop_cnic.find_one({"shop_id": shop_id, "side": side})
        if not doc:
            raise HTTPException(status_code=404, detail="No CNIC uploaded for this shop.")
        data = decrypt_cnic(doc, f"{shop_id}|{side}".encode())
        # audit trail: which admin looked at the ID, and when
        cloud_db.db.market_shop_cnic.update_one({"_id": doc["_id"]},
                                                {"$push": {"viewed_by": {"admin": admin, "at": _now()}}})
        return Response(content=data, media_type="image/jpeg",
                        headers={"Cache-Control": "no-store, private"})

    @router.post("/api/admin/market/shops/{shop_id}/status")
    def admin_shop_status(shop_id: str, payload: ShopStatusRequest, authorization: Optional[str] = Header(None)):
        admin = require_admin(authorization)
        if payload.status not in ("approved", "rejected", "suspended"):
            raise HTTPException(status_code=400, detail="Invalid status.")
        s = cloud_db.db.market_shops.find_one({"shop_id": shop_id})
        if not s:
            raise HTTPException(status_code=404, detail="Shop not found.")
        cloud_db.db.market_shops.update_one({"shop_id": shop_id}, {"$set": {
            "status": payload.status, "reviewed_at": _now(), "reviewed_by": admin,
            "reject_reason": payload.reason.strip()[:200] if payload.status != "approved" else ""}})
        if payload.status == "approved" and s.get("owner_id"):
            # the owner's existing listings now appear under the shop
            cloud_db.db.market_listings.update_many(
                {"owner_id": s["owner_id"]},
                {"$set": {"shop_id": shop_id, "shop_name": s["name"], "seller_name": s["name"]}})
        elif s.get("owner_id"):
            cloud_db.db.market_listings.update_many({"shop_id": shop_id}, {"$set": {"shop_id": None, "shop_name": None}})
        return {"success": True, "status": payload.status}

    @router.get("/api/admin/market/listings")
    def admin_listings(authorization: Optional[str] = Header(None)):
        require_admin(authorization)
        docs = cloud_db.db.market_listings.find({"status": {"$ne": "removed"}}).sort("created_at", -1).limit(300)
        out = []
        for d in docs:
            j = svc.listing_json(d)
            owner = cloud_db.db.users.find_one({"user_id": d.get("owner_id")}, {"email": 1}) or {}
            j["owner_email"] = owner.get("email", "starter shop" if d.get("is_demo") else "")
            out.append(j)
        return {"total": len(out), "listings": out}

    @router.delete("/api/admin/market/listings/{listing_id}")
    def admin_remove_listing(listing_id: str, authorization: Optional[str] = Header(None)):
        admin = require_admin(authorization)
        r = cloud_db.db.market_listings.update_one({"listing_id": listing_id},
                                                   {"$set": {"status": "removed", "removed_by": admin}})
        if not r.matched_count:
            raise HTTPException(status_code=404, detail="Listing not found.")
        return {"success": True}

    @router.post("/api/admin/market/demo")
    def admin_demo(action: str = Query(..., pattern="^(reset|remove)$"), authorization: Optional[str] = Header(None)):
        require_admin(authorization)
        removed = remove_demo(cloud_db)
        added = seed_demo(svc) if action == "reset" else 0
        return {"success": True, "removed": removed, "added": added}

    return router, svc


# ------------------------------------------------------------------ starter shops

DEMO_SHOPS = [
    # name, area, address, lat, lng, premium, description
    ("Karachi Company Fish Corner", "G-9 Markaz", "Karachi Company, G-9 Markaz", 33.6946, 73.0297, True,
     "Daily fresh river and sea fish, cleaned and cut to order."),
    ("F-10 Seafood Hub", "F-10 Markaz", "Main Double Road, F-10 Markaz", 33.6957, 73.0137, True,
     "Imported salmon and Arabian Sea fish, delivered chilled."),
    ("Blue Area Fresh Catch", "Blue Area", "Jinnah Avenue, Blue Area", 33.7096, 73.0590, False,
     "Office-lunch favourite: fried fish and fresh fillets."),
    ("I-8 Machli Ghar", "I-8 Markaz", "Commercial Area, I-8 Markaz", 33.6681, 73.0757, False,
     "Family fish shop since 2009. Rohu and Sulemani every morning."),
    ("G-11 River Fish Point", "G-11 Markaz", "G-11 Markaz, Islamabad", 33.6684, 72.9968, False,
     "Farm-fresh Rohu, Silver Barb and Tilapia."),
    ("Jinnah Super Fish Market", "F-7 Markaz", "Jinnah Super Market, F-7", 33.7215, 73.0560, True,
     "Premium Pomfret, Salmon and party orders."),
    ("I-11 Mandi Fish Wholesale", "I-11 Sabzi Mandi", "Fish Section, Sabzi Mandi I-11", 33.6455, 73.0270, False,
     "Wholesale rates for hotels and restaurants. Minimum 5 kg."),
    ("E-11 Sea Fresh", "E-11 Markaz", "E-11/2 Markaz", 33.6990, 72.9780, False,
     "Small family shop, fresh anchovies and horse mackerel."),
    ("Aabpara Fish House", "Aabpara Market", "Aabpara Market, G-6", 33.7068, 73.0880, False,
     "Old Aabpara fish house: fresh and fried fish daily."),
    ("Bahria Town Fish Hub", "Bahria Town Phase 4", "Civic Center, Bahria Town Phase 4", 33.5267, 73.1188, True,
     "Home delivery across Bahria Town and DHA."),
    ("DHA Phase 2 Fish Mart", "DHA Phase 2", "Sector A Commercial, DHA Phase 2", 33.5254, 73.1563, False,
     "Clean, packed fish ready for the freezer."),
]

# shop index, species, price/kg, kg, photo, run AI check, description
DEMO_LISTINGS = [
    (0, "rohu", 780, 40, "rohu_1.jpg", True, "Fresh Rohu from Head Marala, 1-2 kg each."),
    (0, "sulemani", 900, 15, "sulemani_1.jpg", True, "Sulemani from Karachi, arrived this morning."),
    (1, "salmon", 3000, 8, "salmon_2.jpg", True, "Imported Norwegian salmon, whole fish."),
    (1, "pomfret", 1750, 12, "pomfret_1.jpg", True, "Silver pomfret, medium size."),
    (2, "tilapia", 580, 20, "tilapia_1.jpg", True, "Farm tilapia, cleaned free."),
    (2, "rohu", 950, 10, "rohu_2.jpg", False, "Large Rohu, 3 kg plus."),
    (3, "rohu", 760, 30, "rohu_2.jpg", True, "Rohu, cut and cleaned on the spot."),
    (3, "sulemani", 880, 10, "sulemani_1.jpg", False, "Fresh Sulemani, limited stock."),
    (4, "sufaid_rohu", 600, 35, "sufaid_rohu_1.jpg", True, "Silver barb straight from the farm."),
    (4, "tilapia", 560, 25, "tilapia_1.jpg", False, "Tilapia, 400-600 g each."),
    (5, "pomfret", 1850, 6, "pomfret_2.jpg", True, "Big pomfret for BBQ."),
    (5, "salmon", 3400, 5, "salmon_2.jpg", True, "Salmon steaks or whole fish."),
    (6, "rohu", 690, 200, "rohu_1.jpg", True, "Wholesale Rohu, minimum 5 kg."),
    (6, "sufaid_rohu", 520, 150, "sufaid_rohu_1.jpg", False, "Wholesale silver barb."),
    (6, "tilapia", 470, 120, "tilapia_1.jpg", True, "Wholesale tilapia for restaurants."),
    (7, "anchovy", 480, 15, "anchovy_1.jpg", True, "Fresh anchovies, great for frying."),
    (7, "horsemackerel", 700, 12, "horsemackerel_2.jpg", True, "Horse mackerel from Gwadar."),
    (8, "rohu", 820, 18, "rohu_1.jpg", False, "Rohu for fried fish."),
    (8, "anchovy", 520, 10, "anchovy_2.jpg", True, "Small anchovies, cleaned."),
    (9, "pomfret", 1900, 8, "pomfret_1.jpg", True, "Pomfret, home delivery in Bahria."),
    (9, "salmon", 3250, 4, "salmon_2.jpg", False, "Salmon fillets on order."),
    (10, "horsemackerel", 760, 10, "horsemackerel_2.jpg", True, "Packed horse mackerel, 1 kg packs."),
    (10, "sulemani", 990, 8, "sulemani_1.jpg", True, "Sulemani, cleaned and packed."),
]


def remove_demo(cloud_db) -> int:
    if cloud_db.db is None:
        return 0
    n = cloud_db.db.market_shops.delete_many({"is_demo": True}).deleted_count
    cloud_db.db.market_listings.delete_many({"is_demo": True})
    return n


def seed_demo(svc: MarketplaceService) -> int:
    """Insert the Islamabad starter shops and listings. Contact details are placeholders."""
    db = svc.db
    now = _now()
    shop_ids = []
    for k, (name, area, address, lat, lng, premium, desc) in enumerate(DEMO_SHOPS):
        sid = f"demo{k + 1:02d}"
        shop_ids.append((sid, name))
        db.market_shops.insert_one({
            "shop_id": sid, "owner_id": None, "name": name, "city": "Islamabad", "area": area,
            "address": address, "latitude": lat, "longitude": lng,
            "phone": f"0300 0000{k + 1:03d}", "whatsapp": True, "description": desc,
            "status": "approved", "is_demo": True, "premium": premium,
            "created_at": now - timedelta(days=30 - k), "reviewed_at": now - timedelta(days=29 - k),
            "reviewed_by": "Fish Fresh",
        })
    for k, (si, species, price, kg, photo, verify, desc) in enumerate(DEMO_LISTINGS):
        sid, sname = shop_ids[si]
        doc = {
            "listing_id": f"demo{k + 1:03d}", "owner_id": None, "seller_name": sname,
            "shop_id": sid, "shop_name": sname, "species": species, "price_per_kg": price,
            "quantity_kg": kg, "city": "Islamabad", "area": DEMO_SHOPS[si][1],
            "phone": f"0300 0000{si + 1:03d}", "whatsapp": True, "description": desc,
            "featured": DEMO_SHOPS[si][5], "is_demo": True, "status": "active",
            "created_at": now - timedelta(hours=2 + 3 * k), "expires_at": None,
            "demo_photo": photo, "ai_check": None, "views": 0,
        }
        db.market_listings.insert_one(doc)
        if verify and svc.ai is not None:
            try:
                svc.run_ai_check(doc)  # real model result, not made up
            except Exception as e:
                print(f"[Market] starter-shop AI check failed for {doc['listing_id']}: {e}")
    print(f"[Market] Added {len(DEMO_SHOPS)} starter shops and {len(DEMO_LISTINGS)} listings (Islamabad)")
    return len(DEMO_SHOPS)


def refresh_demo_texts(db):
    """Starter shops that are already in the database get the texts above."""
    for k, row in enumerate(DEMO_SHOPS):
        db.market_shops.update_one({"shop_id": f"demo{k + 1:02d}", "is_demo": True},
                                   {"$set": {"description": row[-1]}})
    for k, row in enumerate(DEMO_LISTINGS):
        db.market_listings.update_one({"listing_id": f"demo{k + 1:03d}", "is_demo": True},
                                      {"$set": {"description": row[-1]}})


def seed_demo_if_empty(svc: MarketplaceService):
    if svc.db is None:
        return
    try:
        svc.ensure_indexes()
        if svc.db.market_shops.count_documents({"is_demo": True}) == 0:
            seed_demo(svc)
        else:
            refresh_demo_texts(svc.db)
    except Exception as e:
        print(f"[Market] starter shops notice: {e}")

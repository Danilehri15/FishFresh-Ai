"""Monthly fish price index from the Pakistan Bureau of Statistics (PBS).

Every month PBS publishes a "Monthly Review on Price Indices" (a PDF). Its annexes
have a line for fish:

    Annexure A  CPI (Urban)  "10 Fish ..."                         city shop prices
    Annexure B  CPI (Rural)  "10 Fish ..."                         village shop prices
    Annexure C  Wholesale    "023 Fish Live Fresh or Chilled ..."  wholesale prices

Each line gives: weight, index this month, last month, same month last year.

The server finds the newest PDF on the PBS price statistics page, reads those
lines and saves them in MongoDB. Market prices are then
    price = base price x (newest index / index in the month the base prices were set)
PBS is checked at most once a day. If it can't be reached, or the PDF layout
changes, the last saved index stays in use and the admin panel shows the error.
"""
import io
import re
import ssl
import threading
import time
import urllib.parse
import urllib.request
from datetime import datetime, timezone
from typing import Any, Dict, List, Optional, Tuple

try:
    import certifi
    _SSL = ssl.create_default_context(cafile=certifi.where())
except Exception:  # certifi missing: use the system certificates
    _SSL = ssl.create_default_context()

PBS_PAGE = "https://www.pbs.gov.pk/price-statistics/"
USER_AGENT = "Mozilla/5.0 (compatible; FishFreshPriceBot/1.0)"
CHECK_EVERY_SECONDS = 24 * 3600
RETRY_AFTER_FAIL_SECONDS = 3 * 3600
MAX_PAGE_BYTES = 3 * 1024 * 1024
MAX_PDF_BYTES = 15 * 1024 * 1024

INDEX_COLLECTION = "fish_price_index"     # one document per month, _id "YYYY-MM"
STATUS_COLLECTION = "fish_price_status"   # one document, _id "pbs"

MONTHS = ["jan", "feb", "mar", "apr", "may", "jun", "jul", "aug", "sep", "oct", "nov", "dec"]

# The month the base prices in market_price_service.py belong to
# (PBS Monthly Review on Price Indices, November 2026).
BASE_INDEX: Dict[str, Any] = {
    "_id": "2026-11",
    "month_label": "Nov 2026",
    "urban": {"now": 223.90, "prev": 227.47, "year_ago": 225.91},
    "rural": {"now": 242.36, "prev": 242.00, "year_ago": 232.77},
    "wpi": {"now": 245.21, "prev": 240.09, "year_ago": 228.02},
    "source": "pbs",
    "source_url": "https://www.pbs.gov.pk/wp-content/uploads/2020/07/Monthly-Review-November2026.pdf",
}


def month_label(key: str) -> str:
    y, m = key.split("-")
    return f"{MONTHS[int(m) - 1].title()} {y}"


def _now_iso() -> str:
    return datetime.now(timezone.utc).strftime("%Y-%m-%dT%H:%M:%SZ")


def _http_get(url: str, max_bytes: int) -> bytes:
    req = urllib.request.Request(url, headers={"User-Agent": USER_AGENT})
    with urllib.request.urlopen(req, timeout=40, context=_SSL) as resp:
        data = resp.read(max_bytes + 1)
    if len(data) > max_bytes:
        raise ValueError(f"{url} is larger than expected")
    return data


# ---------------- finding and reading the PDF ----------------

_PDF_LINK = re.compile(r"""href=["']([^"']+?\.pdf)["']""", re.I)
_FILE_MONTH = re.compile(r"(jan|feb|mar|apr|may|jun|jul|aug|sep|oct|nov|dec)[a-z]*[-_ ]?(20\d\d)", re.I)


def find_latest_review(html: str, page_url: str = PBS_PAGE) -> Optional[Tuple[str, str]]:
    """Newest "Monthly Review" PDF linked from the PBS page: (url, "YYYY-MM")."""
    best = None
    for href in _PDF_LINK.findall(html):
        url = urllib.parse.urljoin(page_url, href.replace("&amp;", "&"))
        name = urllib.parse.unquote(url.rsplit("/", 1)[-1])
        if "review" not in name.lower():
            continue
        m = _FILE_MONTH.search(name)
        if not m:
            continue
        key = f"{m.group(2)}-{MONTHS.index(m.group(1).lower()) + 1:02d}"
        if best is None or key > best[1]:
            best = (url, key)
    return best


_ANNEX = [("urban", re.compile(r"Annexure\s+A\b.*Urban", re.I)),
          ("rural", re.compile(r"Annexure\s+B\b.*Rural", re.I)),
          ("wpi", re.compile(r"Annexure\s+C\b.*Wholesale", re.I))]
_FISH_LINE = re.compile(
    r"(?m)^\s*\d+\s+Fish\b[A-Za-z ,&]*?\s+(\d+\.\d+)\s+(\d+\.\d+)\s+(\d+\.\d+)\s+(\d+\.\d+)")
_REPORT_MONTH = re.compile(r"Change\s+in\s+([A-Za-z]{3})[a-z]*\.?\s+(20\d\d)\s+over", re.I)


def parse_review(pdf_bytes: bytes) -> Dict[str, Any]:
    """Read the three fish lines and the report month from a Monthly Review PDF."""
    from pypdf import PdfReader  # imported here so the server starts even without it

    reader = PdfReader(io.BytesIO(pdf_bytes))
    found: Dict[str, Dict[str, float]] = {}
    key = None
    # The annexes are at the end of the report, so read from the back.
    for page in reversed(reader.pages):
        text = page.extract_text() or ""
        head = " ".join(text.split()[:40])
        kind = next((k for k, rx in _ANNEX if rx.search(head)), None)
        if kind is None:
            continue
        if key is None:
            m = _REPORT_MONTH.search(text)
            if m and m.group(1).lower() in MONTHS:
                key = f"{m.group(2)}-{MONTHS.index(m.group(1).lower()) + 1:02d}"
        if kind in found:
            continue
        m = _FISH_LINE.search(text)
        if m:
            now, prev, year_ago = (float(m.group(i)) for i in (2, 3, 4))
            found[kind] = {"now": now, "prev": prev, "year_ago": year_ago}
        if len(found) == 3 and key:
            break

    if key is None:
        raise ValueError("could not find the report month in the PDF")
    if "urban" not in found:
        raise ValueError("could not find the fish line in the city price table (Annexure A)")
    for kind, v in found.items():
        if not all(20 < x < 5000 for x in v.values()) or not 0.7 < v["now"] / v["prev"] < 1.3:
            raise ValueError(f"fish index numbers look wrong in the {kind} table: {v}")
    return {"_id": key, "month_label": month_label(key), **found}


# ---------------- the store ----------------

class FishPriceIndex:
    """Holds the newest fish index; saves to MongoDB when the database is up."""

    def __init__(self):
        self._cloud_db = None
        self._latest: Dict[str, Any] = dict(BASE_INDEX)
        self._status: Dict[str, Any] = {"last_check_at": None, "last_ok": None, "message": "Not checked yet."}
        self._last_check = 0.0
        self._lock = threading.Lock()

    # --- database ---

    def _db(self):
        return getattr(self._cloud_db, "db", None) if self._cloud_db is not None else None

    def attach(self, cloud_db) -> None:
        """Use MongoDB for storage and load what was saved before."""
        self._cloud_db = cloud_db
        db = self._db()
        if db is None:
            return
        try:
            db[INDEX_COLLECTION].update_one({"_id": BASE_INDEX["_id"]},
                                            {"$setOnInsert": {**BASE_INDEX, "saved_at": _now_iso()}},
                                            upsert=True)
            newest = next(iter(db[INDEX_COLLECTION].find().sort("_id", -1).limit(1)), None)
            if newest and newest["_id"] >= self._latest["_id"]:
                self._latest = newest
            status = db[STATUS_COLLECTION].find_one({"_id": "pbs"})
            if status:
                status.pop("_id", None)
                self._status = status
                ts = status.get("last_check_ts")
                if ts:
                    self._last_check = float(ts)
        except Exception as e:
            print(f"[FishIndex] could not load saved index: {e}")

    def _save_index(self, doc: Dict[str, Any]) -> None:
        db = self._db()
        if db is not None:
            db[INDEX_COLLECTION].replace_one({"_id": doc["_id"]}, doc, upsert=True)

    def _save_status(self) -> None:
        db = self._db()
        if db is not None:
            try:
                db[STATUS_COLLECTION].replace_one({"_id": "pbs"}, {"_id": "pbs", **self._status}, upsert=True)
            except Exception as e:
                print(f"[FishIndex] could not save status: {e}")

    # --- reading ---

    def latest(self) -> Dict[str, Any]:
        return self._latest

    def status(self) -> Dict[str, Any]:
        db = self._db()
        history: List[Dict[str, Any]] = []
        if db is not None:
            try:
                history = list(db[INDEX_COLLECTION].find({}, {"_id": 1, "month_label": 1, "urban": 1,
                                                              "wpi": 1, "source": 1, "entered_by": 1})
                               .sort("_id", -1).limit(12))
            except Exception:
                history = []
        latest = {k: v for k, v in self._latest.items() if k != "_id"}
        return {"latest": {"month": self._latest["_id"], **latest},
                "base_month": BASE_INDEX["month_label"],
                "status": {k: v for k, v in self._status.items() if k != "last_check_ts"},
                "checking": self._lock.locked(),
                "history": [{"month": h.pop("_id"), **h} for h in history]}

    # --- updating ---

    def maybe_refresh(self) -> None:
        """Start a background check if the last one is old enough. Never blocks."""
        wait = CHECK_EVERY_SECONDS if self._status.get("last_ok") is not False else RETRY_AFTER_FAIL_SECONDS
        if time.time() - self._last_check < wait or self._lock.locked():
            return
        threading.Thread(target=self.refresh, daemon=True, name="pbs_fish_index").start()

    def refresh(self, force: bool = False) -> Dict[str, Any]:
        """Check PBS now. Returns the status."""
        if not self._lock.acquire(blocking=False):
            return {**self._status, "message": "A check is already running."}
        try:
            self._last_check = time.time()
            html = _http_get(PBS_PAGE, MAX_PAGE_BYTES).decode("utf-8", "replace")
            found = find_latest_review(html)
            if not found:
                raise ValueError("no Monthly Review PDF link on the PBS price statistics page")
            url, file_key = found
            have = self._latest
            if not force and (file_key < have["_id"] or (file_key == have["_id"] and have.get("source") == "pbs")):
                self._set_status(True, f"Up to date: newest PBS report is {month_label(file_key)}.", url)
                return self._status
            doc = parse_review(_http_get(url, MAX_PDF_BYTES))
            doc.update({"source": "pbs", "source_url": url, "saved_at": _now_iso()})
            self._save_index(doc)
            if doc["_id"] >= self._latest["_id"]:
                self._latest = doc
            self._set_status(True, f"Read the PBS report for {doc['month_label']}.", url)
        except Exception as e:
            print(f"[FishIndex] PBS check failed: {e}")
            self._set_status(False, f"PBS update failed: {str(e)[:200]}", None)
        finally:
            self._lock.release()
        return self._status

    def _set_status(self, ok: bool, message: str, url: Optional[str]) -> None:
        self._status = {"last_check_at": _now_iso(), "last_check_ts": self._last_check,
                        "last_ok": ok, "message": message,
                        "last_success_at": _now_iso() if ok else self._status.get("last_success_at"),
                        "pdf_url": url or self._status.get("pdf_url")}
        self._save_status()

    def set_manual(self, month: str, city_index: float, wholesale_index: Optional[float],
                   entered_by: str) -> Dict[str, Any]:
        """An admin types in the index for a month (when PBS can't be read)."""
        if not re.fullmatch(r"20\d\d-(0[1-9]|1[0-2])", month or ""):
            raise ValueError("Month must look like 2026-12.")
        for v in (city_index, wholesale_index):
            if v is not None and not 20 < v < 5000:
                raise ValueError("Index numbers are usually between 100 and 1000 (PBS, 2015-16 = 100).")
        if month < BASE_INDEX["_id"]:
            raise ValueError(f"Month can't be before {month_label(BASE_INDEX['_id'])}, when the base prices were set.")
        prev = self._previous(month)
        doc = {"_id": month, "month_label": month_label(month),
               "urban": {"now": city_index, "prev": prev["urban"]["now"] if prev else None, "year_ago": None},
               "source": "manual", "entered_by": entered_by, "saved_at": _now_iso()}
        if wholesale_index is not None:
            doc["wpi"] = {"now": wholesale_index,
                          "prev": (prev.get("wpi") or {}).get("now") if prev else None, "year_ago": None}
        self._save_index(doc)
        if month >= self._latest["_id"]:
            self._latest = doc
        return doc

    def _previous(self, month: str) -> Optional[Dict[str, Any]]:
        db = self._db()
        if db is not None:
            return next(iter(db[INDEX_COLLECTION].find({"_id": {"$lt": month}}).sort("_id", -1).limit(1)), None)
        return self._latest if self._latest["_id"] < month else None


fish_index = FishPriceIndex()

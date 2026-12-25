"""Fish market prices (PKR per kg).

The base prices below were set for November-December 2026. Every month they are
moved up or down with the official fish price index from the Pakistan Bureau of
Statistics (see fish_price_index.py):
    shop prices      x  (city fish index now / city fish index Nov 2026)
    wholesale prices x  (wholesale fish index now / wholesale fish index Nov 2026)
"""
from typing import Any, Dict, List, Optional

from backend.services.fish_price_index import BASE_INDEX, fish_index

SHOP_SURVEY = "Shop prices, Dec 2026"
ESTIMATE = "Estimate (no current Pakistani shop price found)"

# Base prices (month of BASE_INDEX). "price_basis" says where each one comes from.
MARKET_DATA = [
    {
        "species_id": "rohu",
        "display_name": "Rohu (Rahu)",
        "scientific_name": "Labeo rohita",
        "category": "Freshwater Major Carp",
        # FreshFish.pk 812, Green Valley 849, D Fresh 780-950, Wholesome Seafood 950,
        # Zabiha Halal Lahore 970-980 (checked 10 Dec 2026)
        "karachi_harbour_pkr": 800,
        "lahore_market_pkr": 880,
        "islamabad_market_pkr": 940,
        "retail_avg_pkr": 870,
        "wholesale_avg_pkr": 730,
        "fair_price_min": 780,
        "fair_price_max": 990,
        "price_basis": SHOP_SURVEY,
        "supply_status": "High (Freshwater Harvest)"
    },
    {
        "species_id": "sufaid_rohu",
        "display_name": "Silver Barb",
        "scientific_name": "Barbonymus gonionotus",
        "category": "Freshwater Barb",
        "karachi_harbour_pkr": 520,
        "lahore_market_pkr": 600,
        "islamabad_market_pkr": 650,
        "retail_avg_pkr": 590,
        "wholesale_avg_pkr": 480,
        "fair_price_min": 500,
        "fair_price_max": 700,
        "price_basis": ESTIMATE,
        "supply_status": "Abundant (Aquaculture)"
    },
    {
        "species_id": "tilapia",
        "display_name": "Dayya / Nile Tilapia",
        "scientific_name": "Oreochromis niloticus",
        "category": "Freshwater Cichlid",
        "karachi_harbour_pkr": 480,
        "lahore_market_pkr": 550,
        "islamabad_market_pkr": 600,
        "retail_avg_pkr": 540,
        "wholesale_avg_pkr": 440,
        "fair_price_min": 450,
        "fair_price_max": 650,
        "price_basis": ESTIMATE,
        "supply_status": "High Supply"
    },
    {
        "species_id": "sulemani",
        "display_name": "Sulemani (Milkfish)",
        "scientific_name": "Chanos chanos",
        "category": "Coastal Marine / Brackish",
        "karachi_harbour_pkr": 750,
        "lahore_market_pkr": 850,
        "islamabad_market_pkr": 920,
        "retail_avg_pkr": 840,
        "wholesale_avg_pkr": 700,
        "fair_price_min": 750,
        "fair_price_max": 950,
        "price_basis": ESTIMATE,
        "supply_status": "Moderate"
    },
    {
        "species_id": "pomfret",
        "display_name": "Poplet (Silver Pomfret)",
        "scientific_name": "Pampus argenteus",
        "category": "Premium Coastal Marine",
        # FreshFish.pk "Safaid Paplet (White Pomfret)" Rs 1,773 (checked 10 Dec 2026)
        "karachi_harbour_pkr": 1530,
        "lahore_market_pkr": 1800,
        "islamabad_market_pkr": 1970,
        "retail_avg_pkr": 1770,
        "wholesale_avg_pkr": 1470,
        "fair_price_min": 1550,
        "fair_price_max": 2050,
        "price_basis": SHOP_SURVEY,
        "supply_status": "Limited Catch"
    },
    {
        "species_id": "salmon",
        "display_name": "Atlantic Salmon",
        "scientific_name": "Salmo salar",
        "category": "Imported / Cold-water Marine",
        "karachi_harbour_pkr": 2600,
        "lahore_market_pkr": 2850,
        "islamabad_market_pkr": 3100,
        "retail_avg_pkr": 2850,
        "wholesale_avg_pkr": 2400,
        "fair_price_min": 2500,
        "fair_price_max": 3300,
        "price_basis": ESTIMATE,
        "supply_status": "Imported Cold-Chain"
    },
    {
        "species_id": "anchovy",
        "display_name": "European Anchovy (Hamsi)",
        "scientific_name": "Engraulis encrasicolus",
        "category": "Small Marine Forage Fish",
        "karachi_harbour_pkr": 380,
        "lahore_market_pkr": 450,
        "islamabad_market_pkr": 500,
        "retail_avg_pkr": 440,
        "wholesale_avg_pkr": 320,
        "fair_price_min": 350,
        "fair_price_max": 550,
        "price_basis": ESTIMATE,
        "supply_status": "High Catch"
    },
    {
        "species_id": "horsemackerel",
        "display_name": "Horse Mackerel (Istavrit)",
        "scientific_name": "Trachurus trachurus",
        "category": "Pelagic Marine Fish",
        "karachi_harbour_pkr": 580,
        "lahore_market_pkr": 650,
        "islamabad_market_pkr": 720,
        "retail_avg_pkr": 650,
        "wholesale_avg_pkr": 520,
        "fair_price_min": 550,
        "fair_price_max": 750,
        "price_basis": ESTIMATE,
        "supply_status": "Moderate"
    },
    {
        "species_id": "catla",
        "display_name": "Thaila (Catla)",
        "scientific_name": "Labeo catla",
        "category": "Freshwater Major Carp",
        # Native.pk 719, SeaFresh 800, Wholesome Seafood 850, Tollinton.pk Lahore 850;
        # Karachi harbour 480 (Mahi.pk) (checked 25 Dec 2026)
        "karachi_harbour_pkr": 750,
        "lahore_market_pkr": 810,
        "islamabad_market_pkr": 860,
        "retail_avg_pkr": 800,
        "wholesale_avg_pkr": 600,
        "fair_price_min": 680,
        "fair_price_max": 920,
        "price_basis": SHOP_SURVEY,
        "supply_status": "High (Fish Farms)"
    },
    {
        "species_id": "mushka",
        "display_name": "Mushka (Croaker)",
        "scientific_name": "Otolithes ruber",
        "category": "Arabian Sea Fish",
        # Fresh Cuts 1,000-1,500, Wholesome Seafood 1,200-1,950, Metro 1,549,
        # Somani Evergreen 1,650 (checked 25 Dec 2026)
        "karachi_harbour_pkr": 1450,
        "lahore_market_pkr": 1600,
        "islamabad_market_pkr": 1700,
        "retail_avg_pkr": 1550,
        "wholesale_avg_pkr": 1150,
        "fair_price_min": 1200,
        "fair_price_max": 1850,
        "price_basis": SHOP_SURVEY,
        "supply_status": "Good Catch"
    },
    {
        "species_id": "palla",
        "display_name": "Palla (Hilsa)",
        "scientific_name": "Tenualosa ilisha",
        "category": "River and Sea Shad",
        # Wholesome Seafood 3,800, Imran Seafood 5,500 (2-3 fish per kg); fish of
        # 1 kg and more cost far more; Karachi harbour 2,000 (Mahi.pk) (checked 25 Dec 2026)
        "karachi_harbour_pkr": 3500,
        "lahore_market_pkr": 3900,
        "islamabad_market_pkr": 4100,
        "retail_avg_pkr": 3800,
        "wholesale_avg_pkr": 2500,
        "fair_price_min": 2500,
        "fair_price_max": 5500,
        "price_basis": SHOP_SURVEY,
        "supply_status": "Rare and Seasonal"
    },
    {
        "species_id": "surmai",
        "display_name": "Surmai (King Fish)",
        "scientific_name": "Scomberomorus commerson",
        "category": "Large Sea Mackerel",
        # FreshFish.pk 1,185-1,757, Wholesome Seafood 1,730, FishMart Karachi 2,050;
        # Karachi harbour 1,700 (Mahi.pk) (checked 25 Dec 2026)
        "karachi_harbour_pkr": 1700,
        "lahore_market_pkr": 1850,
        "islamabad_market_pkr": 1950,
        "retail_avg_pkr": 1800,
        "wholesale_avg_pkr": 1500,
        "fair_price_min": 1450,
        "fair_price_max": 2150,
        "price_basis": SHOP_SURVEY,
        "supply_status": "Good Catch"
    },
    {
        "species_id": "trout",
        "display_name": "Trout",
        "scientific_name": "Oncorhynchus mykiss / Salmo trutta",
        "category": "Cold-water River Fish",
        # Himalayan Trout farm 2,800 (2,200-2,500 for 5 kg and more), Naheed Karachi 1,999
        # (checked 25 Dec 2026)
        "karachi_harbour_pkr": 2600,
        "lahore_market_pkr": 2700,
        "islamabad_market_pkr": 2650,
        "retail_avg_pkr": 2650,
        "wholesale_avg_pkr": 2200,
        "fair_price_min": 2100,
        "fair_price_max": 3000,
        "price_basis": SHOP_SURVEY,
        "supply_status": "Fish Farms in the North"
    }
]

PRICE_FIELDS = ["karachi_harbour_pkr", "lahore_market_pkr", "islamabad_market_pkr",
                "retail_avg_pkr", "fair_price_min", "fair_price_max"]


def _ratio(idx: Dict[str, Any], kind: str) -> float:
    now = (idx.get(kind) or idx["urban"])["now"]
    base = BASE_INDEX[kind]["now"] if kind in idx else BASE_INDEX["urban"]["now"]
    return now / base


def _round10(x: float) -> int:
    return int(round(x / 10.0)) * 10


def _trend(idx: Dict[str, Any]) -> str:
    urban = idx["urban"]
    tag = ("PBS " if idx.get("source") == "pbs" else "") + idx["month_label"][:3]
    if not urban.get("prev"):
        return tag
    pct = (urban["now"] / urban["prev"] - 1) * 100
    sign = "" if abs(pct) < 0.05 else ("+" if pct > 0 else "-")
    return f"{sign}{abs(pct):.1f}% ({tag})"


def price_note(idx: Optional[Dict[str, Any]] = None) -> str:
    idx = idx or fish_index.latest()
    how = "entered by admin" if idx.get("source") == "manual" else "Pakistan Bureau of Statistics"
    return f"Updated monthly with the fish price index ({how}), {idx['month_label']}"


def current_market_data() -> List[Dict[str, Any]]:
    """Base prices moved by the newest PBS fish index."""
    fish_index.maybe_refresh()
    idx = fish_index.latest()
    shop, wholesale = _ratio(idx, "urban"), _ratio(idx, "wpi")
    trend, note = _trend(idx), price_note(idx)
    out = []
    for base in MARKET_DATA:
        item = dict(base)
        for f in PRICE_FIELDS:
            item[f] = _round10(base[f] * shop)
        item["wholesale_avg_pkr"] = _round10(base["wholesale_avg_pkr"] * wholesale)
        item["trend"] = trend
        item["price_note"] = note
        out.append(item)
    return out


def current_retail_price(species_id: str) -> Optional[int]:
    item = next((m for m in current_market_data() if m["species_id"] == species_id), None)
    return item["retail_avg_pkr"] if item else None


class MarketPriceService:
    def get_all_prices(self, city: str = "all") -> Dict[str, Any]:
        data = current_market_data()
        idx = fish_index.latest()
        return {
            "status": "SUCCESS",
            "last_updated": idx.get("saved_at") or idx["month_label"],
            "currency": "PKR / kg",
            "price_index": {
                "month": idx["_id"],
                "month_label": idx["month_label"],
                "source": "Pakistan Bureau of Statistics, Monthly Review on Price Indices"
                          if idx.get("source") == "pbs" else "Entered by admin",
                "source_url": idx.get("source_url"),
                "city_index": idx["urban"]["now"],
                "wholesale_index": (idx.get("wpi") or {}).get("now"),
                "base_month": BASE_INDEX["month_label"],
            },
            "market_sources": [
                f"Fish price index: Pakistan Bureau of Statistics ({idx['month_label']})"
                if idx.get("source") == "pbs" else f"Fish price index entered by admin ({idx['month_label']})",
                "Base prices: Pakistani fish shops, Dec 2026 (Rohu, Pomfret, Thaila, Mushka, Palla, Surmai, Trout); estimates for the rest",
            ],
            "data": data,
        }

    def evaluate_fair_price(self, species_id: str, asking_price_pkr: float, city: str = "lahore") -> Dict[str, Any]:
        matched = next((item for item in current_market_data() if item["species_id"] == species_id), None)
        if not matched:
            return {
                "status": "UNKNOWN_SPECIES",
                "message": "Species market rate data not found."
            }

        city_price = matched.get(f"{city.lower()}_market_pkr", matched["retail_avg_pkr"])
        fair_min = matched["fair_price_min"]
        fair_max = matched["fair_price_max"]

        if asking_price_pkr > fair_max * 1.15:
            verdict = "OVERPRICED"
            advice = f"Warning: The vendor's asking rate (Rs. {asking_price_pkr}/kg) is significantly higher than the usual market rate (Rs. {fair_min} - {fair_max}/kg). Bargain down towards Rs. {city_price}/kg."
        elif asking_price_pkr < fair_min * 0.80:
            verdict = "SUSPICIOUSLY_LOW"
            advice = f"Caution: The asking rate (Rs. {asking_price_pkr}/kg) is far below normal market rate. Please inspect fish freshness, eyes, and gills carefully for spoilage."
        else:
            verdict = "FAIR_PRICE"
            advice = f"Fair deal: Asking rate of Rs. {asking_price_pkr}/kg matches standard retail rate in {city.title()} (Fair range: Rs. {fair_min} - {fair_max}/kg)."

        return {
            "status": "SUCCESS",
            "species_id": species_id,
            "display_name": matched["display_name"],
            "asking_price_pkr": asking_price_pkr,
            "standard_market_rate_pkr": city_price,
            "fair_price_range_pkr": f"Rs. {fair_min} - {fair_max} / kg",
            "verdict": verdict,
            "advice": advice
        }

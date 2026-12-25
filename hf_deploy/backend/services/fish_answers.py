"""Ready answers to the questions people ask most.

FishBot uses them when no AI service can be reached, so it never shows
an error. Safety times follow the US FDA / USDA advice for fish at home. The
fishing ban dates are the yearly ones of Sindh (sea) and Punjab (rivers).
"""
import re
from typing import Optional

from backend.services.ai_engine import SPECIES_METADATA_MAP
from backend.services.market_price_service import current_market_data

# Words people use for our fish. The first word that is found wins.
FISH_WORDS = {
    "surmai": r"surmai|king ?(fish|mackerel)|seer ?fish|spanish mackerel",
    "mushka": r"mushka|croaker",
    "palla": r"\bpall[ao]\b|hilsa|ilish",
    "catla": r"\btha+i?la\b|\bthela\b|\bthail+a\b|[ck]atla",
    "trout": r"trout",
    "horsemackerel": r"horse ?mackerel|mackerel|istavrit",
    "rohu": r"rohu|rahu",
    "tilapia": r"tilapia|dayya|daya",
    "sulemani": r"sulemani|milk ?fish",
    "pomfret": r"pomfret|poplet|paplet",
    "salmon": r"salmon",
    "anchovy": r"anchov|hamsi",
}

FRIED = """**Lahori fried fish** (1 kg rohu, in pieces)
- Wash the fish with salt and lemon, then dry it well.
- Rub it with 1 tbsp ginger-garlic paste, 1 tsp salt, 1 tsp red chilli, 1/2 tsp turmeric, 1 tsp ajwain and 2 tbsp lemon juice. Keep it in the fridge for 1 hour.
- Mix 1 cup gram flour (besan) and 2 tbsp rice flour with a little water. Coat the fish.
- Fry on medium heat, 4-5 minutes each side, until golden and the meat flakes easily.
- Serve with chaat masala, lemon and mint chutney."""

CURRY = """**Machli ka salan** (1 kg fish, in pieces)
- Rub the fish with salt, turmeric and lemon. Wait 15 minutes, fry it lightly and put it aside.
- Fry 2 sliced onions until golden. Add 1 tbsp ginger-garlic paste.
- Add 3 chopped tomatoes, 1 tsp red chilli, 2 tsp coriander powder, 1 tsp cumin and salt. Cook until the oil separates.
- Add 2 cups of water. When it boils, add the fish and cook gently for 8-10 minutes. Shake the pot, do not stir.
- Finish with garam masala, green chillies and fresh coriander."""

GRILLED = """**Tandoori pomfret** (2 whole fish)
- Clean the fish and make 3 cuts on each side.
- Mix 1/2 cup thick yogurt, 1 tbsp ginger-garlic paste, 1 tbsp lemon juice, 1 tsp red chilli, 1 tsp cumin, 1/2 tsp garam masala and salt.
- Coat the fish, also inside the cuts. Keep it in the fridge for 1 hour.
- Grill it, or bake it at 220°C, for 15-20 minutes. Turn it once.
- It is ready when the meat is white and flakes easily."""

TAWA_FRIED = """**Surmai tawa fry** (4 slices)
- Wash and dry the slices.
- Rub them with 1 tbsp ginger-garlic paste, 1 tsp red chilli, 1/2 tsp turmeric, 1 tsp salt, 1 tsp crushed coriander and 2 tbsp lemon juice. Wait 30 minutes.
- Heat 2 tbsp oil on a tawa. Fry on medium heat, 4-5 minutes each side.
- It is ready when the meat is white and flakes easily. Serve with lemon and onions."""

PALLA_FRY = """**Sindhi Palla fry** (1 kg Palla, in slices)
- Rub the slices with salt, turmeric and lemon. Wait 20 minutes.
- Mix 1 tbsp ginger-garlic paste, 1 tbsp crushed coriander, 1 tsp cumin, 1 tsp red chilli and some green chillies. Press it on the fish.
- Fry in a little oil on medium heat, 5 minutes each side, until golden.
- Eat it slowly: Palla has many fine bones."""

TROUT_FRIED = """**Pan-fried trout** (2 whole fish)
- Clean and dry the fish. Rub salt, pepper, garlic and lemon on it, also inside.
- Dust it with a little flour.
- Heat 2 tbsp oil or butter. Fry it 5 minutes on each side on medium heat.
- It is ready when the skin is crisp and the meat flakes easily."""

PAN_FRIED = """**Pan-fried salmon** (2 pieces)
- Dry the fish. Add salt, pepper and a little garlic.
- Heat 1 tbsp oil. Cook it skin side down for 4-5 minutes on medium heat.
- Turn it and cook 2-4 minutes more, until it flakes easily.
- Finish with butter and lemon."""

# (words in the question, answer), the most special topics first
TOPICS = [
    (r"\bbans?\b|banned|closed season|fishing season|season.*fishing", """**Fishing ban in Pakistan**
- Sea in Sindh: every year from 1 June to 31 July, so that fish and shrimp can breed.
- Rivers and canals in Punjab: 1 June to 31 August. Fishing with a rod or a long line is still allowed.
The government sometimes changes the dates, so check the news in May."""),
    (r"\bthaw|defrost", """**Thawing fish**
- Best: in the fridge overnight.
- Faster: in a closed bag in cold water. Change the water every 30 minutes.
- Not on the kitchen counter, the outside goes bad first.
- Cook it soon after and do not freeze it raw again."""),
    (r"freez|frozen", """**Freezing fish**
- Take out the scales, gills and insides. Wash it and dry it well.
- Wrap it tightly, put it in a freezer bag and press the air out.
- Write the date on it and freeze it at -18°C.
- Best within 6 months for rohu, Thaila, tilapia, Mushka and pomfret, and 2-3 months for oily fish: salmon, trout, Palla, Surmai and mackerel.
- Thaw it in the fridge overnight."""),
    (r"spoil|rotten|\bbad\b|kharab|gone off|expired|stale|\bbaa?si\b|poison", """**Signs of a bad fish**
- Eyes: cloudy and sunken
- Gills: brown or grey, not red
- Smell: sour or like ammonia
- Meat: soft, a finger mark stays
- Skin: dull, with sticky slime
Do not eat such a fish. Cooking does not make it safe."""),
    (r"\braw\b|sushi|\bkach+[iae]\b", """**Eating raw fish**
- Better not: raw fish from the market can carry germs and parasites.
- Sushi needs fish that was frozen very cold first (-20°C for 7 days).
- Cooking is safe: the meat is no longer see-through and flakes easily (63°C inside).
- Children, pregnant women and sick people should never eat it raw."""),
    (r"pregnan|\bbab(y|ies)\b|\bkids?\b|child|mercury", """**Fish for children and in pregnancy**
- Good choices with little mercury: salmon, tilapia and anchovy.
- Avoid shark, swordfish, Surmai (king mackerel) and big tuna.
- Cook it fully, never raw. Take out all bones for children.
- 2-3 small meals of fish a week are fine. Ask a doctor if you are not sure."""),
    (r"smell|odou?r|stink|badbu", """**Less fish smell**
- Rub the fish with salt and lemon or vinegar, wait 10-15 minutes and rinse it.
- Or soak it in milk for 20 minutes before cooking.
- Clean your hands and the board with lemon.
A sour or ammonia smell is different: that fish is bad."""),
    (r"\bmilk\b|doodh", """**Fish and milk**
There is no scientific proof that fish and milk together harm you or cause white spots on the skin. Many dishes use both. Avoid it only if you have an allergy to one of them."""),
    (r"\bclean|\bscal(e|es|ing)\b|\bgut(s|ting)?\b|fillet", """**Cleaning a whole fish**
- Scrape the scales off from tail to head with the back of a knife.
- Cut the belly open and pull out the insides.
- Cut out the gills.
- Rinse it with cold water and dry it.
The fish seller will also do it if you ask."""),
    (r"\bbon(e|es|y)\b|kaa?nt[ae]", """**Bones**
- Few bones: pomfret, Surmai, Mushka, tilapia and salmon
- Many small bones: Palla (the most), rohu, Thaila and milkfish (sulemani)
- Anchovy bones are so soft that people eat them."""),
    (r"curry|salan|gravy|karahi", CURRY),
    (r"grill|bbq|barbe|tandoor|tikka|\bbak(e|ed|ing)\b|oven", GRILLED),
    (r"\bfr(y|ied|ying)\b|lahori", None),  # the recipe that suits the fish
    (r"recipe|cook|pakan|tarkeeb|dish", None),
    (r"\bstor(e|ing|age)\b|\bkeep|fridge|refrigerat|how long|shelf|\blasts?\b|\brakh", """**Keeping fish fresh**
- Put it in the coldest part of the fridge (0-4°C) as soon as you are home, in a closed box.
- Raw fish: cook it within 1-2 days. On ice it keeps longer.
- Cooked fish: eat it within 3-4 days.
- Outside the fridge: 2 hours at most, in hot weather only 1 hour.
Not cooking it soon? Freeze it the same day."""),
    (r"health|omega|protein|nutri|vitamin|benefit|calori|faida|\bdiet", """**Why fish is good for you**
- A lot of protein with little bad fat
- Omega-3 for the heart and brain, most in salmon, trout, Palla, mackerel and anchovy
- Vitamin D, vitamin B12 and iodine
Two meals of fish a week are a good goal."""),
    (r"\bfresh|taa?za|\beyes?\b|\bgills?\b|\bbuy", """**A fresh fish has**
- Clear, shiny eyes that stand out
- Bright red or pink gills
- Firm meat that springs back when you press it
- Shiny skin with tight scales
- A mild smell, like clean water
Not sure? Take a photo of the whole fish on Home and the app checks it."""),
    (r"\bsell|\bshops?\b|vendor", """**Selling fish in the app**
- Open the Market tab and apply for a shop.
- Fill in your shop details and add photos of your CNIC.
- The admin checks it. After that you can list your fish."""),
    (r"\bscan|\bphoto|camera|use (the|this) app|how does (it|this|the app) work", """**Checking a fish with the app**
- On Home, take a photo or choose one.
- Show the whole fish, close and in good light.
- You see its name, how fresh it is and how long it keeps."""),
]

GREETING = "Hi, I'm FishBot! Ask me about cooking, storing or buying fish. For example: \"How do I know if a fish is fresh?\""
THANKS = "You're welcome! Enjoy your fish."
NO_ANSWER = """I can't answer that one right now. I can help with:
- Recipes, like Lahori fried fish or fish curry
- How to tell if a fish is fresh or bad
- Storing, freezing and cleaning fish
- Fish prices and the fishing ban"""


def _has(words: str, text: str) -> bool:
    return re.search(words, text) is not None


def which_fish(text: str) -> Optional[str]:
    text = text.lower()
    if _has(r"\bbarbs?\b|\bs[ua]fai?d ra?o?hu", text):
        return "sufaid_rohu"
    return next((k for k, words in FISH_WORDS.items() if _has(words, text)), None)


def _name(species: str) -> str:
    return SPECIES_METADATA_MAP[species]["display_name"]


def prices_in_words(species: Optional[str] = None) -> str:
    """Today's prices, for one fish by city or for all fish."""
    rows = current_market_data()
    one = next((r for r in rows if r["species_id"] == species), None)
    if one:
        about = " These are estimates." if one["price_basis"].startswith("Estimate") else ""
        return (f"**{_name(species)}**, price per kg today\n- Karachi: about Rs {one['karachi_harbour_pkr']:,}\n"
                f"- Lahore: about Rs {one['lahore_market_pkr']:,}\n- Islamabad: about Rs {one['islamabad_market_pkr']:,}\n"
                f"Shops can ask a little more or less.{about}")
    lines = [f"- {_name(r['species_id'])}: Rs {r['retail_avg_pkr']:,}" for r in rows if r["species_id"] in SPECIES_METADATA_MAP]
    return "**Fish prices today**, average per kg\n" + "\n".join(lines) + "\nSee each city in Market, under Prices."


def own_answer(question: str, last_scan: Optional[str] = None) -> Optional[str]:
    """A ready answer, or None when the question is about something else."""
    q = question.lower().strip()
    named = which_fish(q)
    fish = named or (last_scan if _has(r"\b(this|my) fish|\bit\b", q) and last_scan in SPECIES_METADATA_MAP else None)

    if _has(r"\bprices?\b|\bcosts?\b|\brates?\b|how much|kitn[ae]|q[ie]e?mat|keemat|\bcheap|sast[ai]|rupee", q):
        return prices_in_words(fish)
    for words, answer in TOPICS:
        if _has(words, q):
            return answer or {"salmon": PAN_FRIED, "pomfret": GRILLED, "horsemackerel": GRILLED, "surmai": TAWA_FRIED,
                              "palla": PALLA_FRY, "trout": TROUT_FRIED}.get(fish, FRIED)
    if _has(r"(which|what|how many|list).*(fish|species)", q) and not named:
        return "I know these fish best:\n" + "\n".join(f"- {_name(k)}" for k in SPECIES_METADATA_MAP)
    if named:
        info = SPECIES_METADATA_MAP[named]
        return f"**{info['display_name']}** (*{info['scientific_name']}*)\n{info['description']}\n\n{prices_in_words(named)}"
    if _has(r"^(hi+|hello|hey|hy|sala+m|a+s+a?lam|aoa|good (morning|evening|afternoon))\b|who are you|your name|(tum|aap) kaun", q):
        return GREETING
    if _has(r"\bthank|\bthanks|shukria|\bok(ay)?\b", q):
        return THANKS
    return None

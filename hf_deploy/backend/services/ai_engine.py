import json
import io
import threading
from pathlib import Path
from typing import Dict, Any, List, Tuple, Optional
import numpy as np
from PIL import Image

import os

# The models run on LiteRT (TensorFlow Lite): ~10x less memory than full
# TensorFlow, which matters on a 512 MB server. Local development may use
# TensorFlow's built-in interpreter instead; the .tflite files are the same.
try:
    from ai_edge_litert.interpreter import Interpreter
except ImportError:  # pragma: no cover - local fallback
    import tensorflow as _tf

    Interpreter = _tf.lite.Interpreter

# Below this top-1 confidence the fish is reported as "possibly not one of our
# supported species" (the model can only choose among its 8 classes, so a fish
# it was never trained on still gets one of those names). On held-out photos,
# 0.50 flags ~6% of known fish and ~20% of simulated unknown species.
UNKNOWN_SPECIES_THRESHOLD = float(os.getenv("SPECIES_UNKNOWN_THRESHOLD", "0.50"))

# --- Non-fish gatekeeper rules (measured on 1,014 fish + 11 non-fish photos) ---
# ImageNet's own fish categories: tench..stingray (0-6), barracouta..puffer (389-397).
IMAGENET_FISH_CLASSES = list(range(0, 7)) + list(range(389, 398))
# The non-fish word list is ignored when the species model is at least this sure
# it is one of our fish (ImageNet often mistakes market fish for "sea lion",
# "water snake", "plastic bag", ... which wrongly rejected 12.5% of real fish).
# 0.80 rejected fewer real fish (4.5%) but let the dog and bee sample photos
# through as "salmon" (83% / 91%); 0.95 keeps every non-fish sample rejected.
SPECIES_VETO_CONF = 0.95
# Catch-all for non-fish the word list has no word for (e.g. a horse seen as
# "dingo / sorrel / lion"): ImageNet sees almost no fish AND the species model
# is unsure.
MAX_FISH_MASS_FOR_CATCHALL = 0.02
MAX_SPECIES_CONF_FOR_CATCHALL = 0.60

# --- Fish / not-fish layer (models/fish_gate.json) ---
# A linear layer on MobileNetV3Large's 1280-d image features, trained on 4,114
# fish and 8,534 non-fish photos (COCO + Caltech-101). On 5,000 other non-fish
# photos the old rules above let 21.3% through; this lets 1.6% through, while
# accepting 98.8% of unseen photos of our fish (old rules: 91.8%).
# A photo is a fish if the layer says so, OR ImageNet's top-1 label is a fish
# category (keeps more fish species we were never trained on, e.g. bass) AND
# the layer gives it at least TOP1_FISH_MIN_SCORE. That second condition stops
# human faces / selfies: ImageNet calls many face close-ups "tench" (its tench
# photos are mostly anglers holding the fish). On 4,000 face photos (LFW) it
# cut faces getting through from 1.1% to 0.3%, with no change on real fish
# (iNaturalist 98.6%, market photos 98.7%, held-out training fish 98.8%).
FISH_GATE_PATH_NAME = "fish_gate.json"
TOP1_FISH_MIN_SCORE = 0.15

PROJECT_DIR = Path(__file__).resolve().parent.parent.parent
MODELS_DIR = PROJECT_DIR / "models"
DEFAULT_IMAGE_SIZE = (224, 224)

# ImageNet class names for the non-fish filter's messages (index -> [id, name]).
_IMAGENET = json.loads((MODELS_DIR / "imagenet_class_index.json").read_text(encoding="utf-8"))


def decode_imagenet(probs: np.ndarray, top: int = 3) -> List[Tuple[str, str, float]]:
    """Top ImageNet classes as (wnid, name, probability), like Keras' decode_predictions."""
    idx = np.argsort(probs)[::-1][:top]
    return [(_IMAGENET[str(int(i))][0], _IMAGENET[str(int(i))][1], float(probs[i])) for i in idx]


class TFLiteModel:
    """One .tflite model with a single 1x224x224x3 float input."""

    def __init__(self, path: Path):
        self.it = Interpreter(model_path=str(path))
        inp = self.it.get_input_details()[0]
        self.it.resize_tensor_input(inp["index"], [1, 224, 224, 3])
        self.it.allocate_tensors()
        self._in = inp["index"]
        self._outs = [o["index"] for o in self.it.get_output_details()]

    def __call__(self, batch: np.ndarray) -> List[np.ndarray]:
        self.it.set_tensor(self._in, batch.astype(np.float32))
        self.it.invoke()
        return [self.it.get_tensor(i).copy() for i in self._outs]

SPECIES_METADATA_MAP = {
    "rohu": {
        "display_name": "Rohu",
        "local_name": "Rahu / Rohu Mach",
        "scientific_name": "Labeo rohita",
        "category": "Freshwater Major Carp",
        "typical_market_price_pkr": 750,
        "description": "The most popular freshwater carp in Pakistan. Known for its firm, flavorful white flesh, high protein, and cultural importance in Pakistani cuisine."
    },
    "sufaid_rohu": {
        "display_name": "Sufaid Rohu / Silver Carp",
        "local_name": "Sufaid Rahu",
        "scientific_name": "Hypophthalmichthys molitrix",
        "category": "Freshwater Silver Carp",
        "typical_market_price_pkr": 600,
        "description": "A silvery freshwater carp cultivated widely across Punjab and Sindh aquaculture farms. Lean texture with delicate, tender meat."
    },
    "tilapia": {
        "display_name": "Dayya / Nile Tilapia",
        "local_name": "Dayya",
        "scientific_name": "Oreochromis niloticus",
        "category": "Freshwater Cichlid",
        "typical_market_price_pkr": 550,
        "description": "Fast-growing, mild-flavored freshwater fish known locally as Dayya. Very popular for pan-frying, whole grilling, and daily household cooking."
    },
    "sulemani": {
        "display_name": "Sulemani / Milkfish",
        "local_name": "Sulemani",
        "scientific_name": "Chanos chanos",
        "category": "Coastal Marine / Brackish",
        "typical_market_price_pkr": 850,
        "description": "Prized coastal and brackish water fish with bright silver scales. Tender, sweet, and rich in healthy omega-3 fatty acids."
    },
    "pomfret": {
        "display_name": "Poplet / Silver Pomfret",
        "local_name": "Poplet / White Pomfret",
        "scientific_name": "Pampus argenteus",
        "category": "Premium Marine Fish",
        "typical_market_price_pkr": 1600,
        "description": "Pakistan's premium coastal marine fish. Diamond-shaped with soft, butter-textured flesh, single bone structure, and exceptional taste."
    },
    "salmon": {
        "display_name": "Atlantic Salmon",
        "local_name": "Salmon",
        "scientific_name": "Salmo salar",
        "category": "Cold-water Marine Fish",
        "typical_market_price_pkr": 2800,
        "description": "High-end commercial marine fish renowned for its vibrant pink flesh, rich healthy oils, and delicate buttery texture."
    },
    "anchovy": {
        "display_name": "European Anchovy",
        "local_name": "Hamsi / Small Marine Fish",
        "scientific_name": "Engraulis encrasicolus",
        "category": "Small Marine Forage Fish",
        "typical_market_price_pkr": 450,
        "description": "Small, slender silvery forage fish. Highly rich in calcium, iron, and savory umami flavor, commonly fried crispy."
    },
    "horsemackerel": {
        "display_name": "Horse Mackerel",
        "local_name": "Istavrit",
        "scientific_name": "Trachurus trachurus",
        "category": "Pelagic Marine Fish",
        "typical_market_price_pkr": 650,
        "description": "Fast-swimming pelagic marine fish with firm dark meat and distinct lateral scutes. Excellent for traditional grilling and smoking."
    }
}

class AIEngine:
    def __init__(self):
        self.species_model: Optional[TFLiteModel] = None
        self.freshness_model: Optional[TFLiteModel] = None
        self.gatekeeper_model: Optional[TFLiteModel] = None  # MobileNetV3Large (ImageNet)
        self.fish_gate_w = None
        self.fish_gate_b = 0.0
        self.fish_gate_threshold = 0.5
        self.species_labels = []
        self.freshness_labels = []
        # LiteRT interpreters are not thread-safe: one scan at a time.
        self._lock = threading.Lock()
        self._load_models()

    def _load_models(self):
        sp_path = MODELS_DIR / "species_detection.tflite"
        fr_path = MODELS_DIR / "freshness_detection.tflite"
        sp_meta_path = MODELS_DIR / "species_detection_labels.json"
        fr_meta_path = MODELS_DIR / "freshness_detection_labels.json"

        if sp_path.exists() and sp_meta_path.exists():
            self.species_model = TFLiteModel(sp_path)
            self.species_labels = json.loads(sp_meta_path.read_text(encoding="utf-8"))["labels"]
            print(f"[AI Engine] Loaded Species Model ({len(self.species_labels)} classes)")

        if fr_path.exists() and fr_meta_path.exists():
            self.freshness_model = TFLiteModel(fr_path)
            self.freshness_labels = json.loads(fr_meta_path.read_text(encoding="utf-8"))["labels"]
            print("[AI Engine] Loaded Freshness Model")

        try:
            # One pass gives both the 1280-d features and the ImageNet probabilities.
            self.gatekeeper_model = TFLiteModel(MODELS_DIR / "fish_gate_mobilenetv3.tflite")
            print("[AI Engine] Loaded General Vision Gatekeeper Model")
            gate = json.loads((MODELS_DIR / FISH_GATE_PATH_NAME).read_text(encoding="utf-8"))
            self.fish_gate_w = np.asarray(gate["weights"], dtype=np.float32)
            self.fish_gate_b = float(gate["bias"])
            self.fish_gate_threshold = float(gate["threshold"])
            print("[AI Engine] Loaded fish / not-fish layer")
        except Exception as e:
            print(f"[AI Engine] Notice on Gatekeeper: {e}")

        # Warm up so the first user scan is quick.
        try:
            dummy = np.zeros((1, 224, 224, 3), dtype=np.float32)
            for m in (self.species_model, self.freshness_model, self.gatekeeper_model):
                if m is not None:
                    m(dummy)
            print("[AI Engine] Models warmed up and ready for instant inference!")
        except Exception as e:
            print(f"[AI Engine] Notice on warmup: {e}")

    def _gate_outputs(self, batch: np.ndarray) -> Tuple[np.ndarray, np.ndarray]:
        """(1280-d features, 1000 ImageNet probabilities) for one photo."""
        outs = self.gatekeeper_model(batch)
        feat = next(o for o in outs if o.size == 1280).reshape(-1)
        probs = next(o for o in outs if o.size == 1000).reshape(-1)
        return feat, probs

    def check_gatekeeper(self, batch_img: np.ndarray, species_conf: float) -> Tuple[bool, Optional[str], float]:
        """Return (is_non_fish, detected_label, label_confidence_percent).

        `species_conf` is the species model's top-1 confidence for the same photo.
        """
        if self.gatekeeper_model is None:
            return False, None, 0.0
        try:
            # MobileNetV3 has its own input scaling built in: raw 0-255 pixels go in.
            feat, probs = self._gate_outputs(batch_img)
            if self.fish_gate_w is not None:
                return self.fish_gate_decision(feat, probs)
            # Fallback (fish_gate.json missing): the older word-list rules.
            return self.gatekeeper_decision(probs, species_conf)
        except Exception as e:
            print(f"[Gatekeeper Error] {e}")
            return False, None, 0.0

    def fish_gate_score(self, features: np.ndarray) -> float:
        z = float(np.dot(features.astype(np.float32), self.fish_gate_w) + self.fish_gate_b)
        return 1.0 / (1.0 + np.exp(-max(-30.0, min(30.0, z))))

    def fish_gate_decision(self, features: np.ndarray, probs: np.ndarray) -> Tuple[bool, Optional[str], float]:
        """Return (is_non_fish, imagenet_label, label_confidence_percent)."""
        top1 = int(np.argmax(probs))
        score = self.fish_gate_score(features)
        if score >= self.fish_gate_threshold or (top1 in IMAGENET_FISH_CLASSES and score >= TOP1_FISH_MIN_SCORE):
            return False, None, 0.0
        _, name, conf = decode_imagenet(probs, top=1)[0]
        return True, name.replace("_", " ").title(), round(float(conf) * 100, 1)

    @staticmethod
    def gatekeeper_decision(probs: np.ndarray, species_conf: float) -> Tuple[bool, Optional[str], float]:
        """Decide fish / non-fish from ImageNet probabilities (1000) + species confidence."""
        top3 = decode_imagenet(probs, top=3)
        top3_idx = [int(i) for i in np.argsort(probs)[::-1][:3]]

        # 1. ImageNet itself sees one of its fish categories -> fish.
        #    (Exact categories, not word fragments: "eel" used to match "car_wheel",
        #    "ray" matched "tray", "gar" matched "cougar".)
        if any(i in IMAGENET_FISH_CLASSES for i in top3_idx):
            return False, None, 0.0

        NON_FISH_KEYWORDS = {
                "limousine", "minibus", "minivan", "wagon", "pickup", "cab", "sedan", "coupe",
                "jeep", "convertible", "racer", "sports_car", "wheel", "tire", "bus", "truck",
                "car", "vehicle", "motorcycle", "bicycle",
                  "cat", "tabby", "siamese", "persian",
                "dog", "terrier", "retriever", "hound", "shepherd", "poodle", "horse", "cow",
                "sheep", "goat", "pig", "elephant", "bear", "monkey", "bird", "chair", "sofa",
                "table", "desk", "bed", "laptop", "computer", "phone", "television", "pizza",
                "burger", "sandwich", "apple", "banana", "flower", "building", "house", "face",
                "finger", "hand", "nail", "person", "man", "woman", "child", "boy", "girl", "leg",
                "arm", "foot", "shoe", "boot", "sneaker", "shirt", "suit", "tie", "jean", "pants",
                "jacket", "coat", "hat", "cap", "glasses", "sunglasses", "mask", "glove", "watch",
                "ring", "necklace", "bracelet", "earring", "backpack", "bag", "wallet", "purse",
                "bottle", "cup", "mug", "plate", "bowl", "fork", "knife", "spoon", "paper", "book",
                "pen", "pencil", "keyboard", "mouse", "monitor", "screen", "camera", "lens",
                "wall", "floor", "ceiling", "window", "door", "tree", "grass", "dirt", "rock",
                "stone", "sand", "water", "sky", "cloud", "sun", "moon", "star", "stool", "ottoman", "barstool", "furniture", "couch", "wardrobe", "cabinet", "dresser", "mirror", "lamp", "rug", "carpet", "fan", "ceiling_fan", "television", "tv", "microwave", "oven", "refrigerator", "fridge", "stove", "sink", "toilet", "bathtub", "shower", "trash_can", "ashcan", "dustbin", "wastebasket", "garbage_can", "pot", "pan", "plate", "bowl", "cup", "mug", "glass", "bottle", "jug", "pitcher", "vase", "flower", "plant", "tree", "grass", "leaf", "rock", "stone", "sand", "dirt", "soil", "mountain", "hill", "valley", "river", "lake", "ocean", "sea", "sky", "cloud", "sun", "moon", "star", "car", "truck", "bus", "van", "motorcycle", "bike", "bicycle", "scooter", "skateboard", "roller_skates", "shoe", "boot", "sandal", "slipper", "sock", "pants", "shirt", "jacket", "coat", "hat", "cap", "glove", "scarf", "tie", "belt", "watch", "ring", "necklace", "bracelet", "earring", "glasses", "sunglasses", "hook", "matchstick", "torch", "bubble", "face_powder", "lipstick", "lotion", "hair_spray", "perfume", "ski_mask", "oxygen_mask", "wig", "hair", "skin", "head", "neck_brace", "bandana", "bow_tie", "tie", "sunglass", "glasses", "goggles", "diaper", "pajama", "sweatshirt", "jersey", "t-shirt", "suit", "abaya", "cloak", "web_site", "digital_clock", "analog_clock", "envelope", "cellular", "telephone", "web_site", "comic_book", "seat_belt", "lipstick",
                "hair_spray", "perfume", "microphone", "ipod", "abaya", "cloak", "sweatshirt",
                "jersey", "t-shirt", "cardigan", "pajama", "bath_towel", "diaper", "apron",
                "bikini", "bathing_cap", "cowboy_hat", "sombrero", "wig", "cellular_telephone",
                "lens_cap", "loudspeaker", "cd_player", "iPod", "remote_control", "tripod",
                "joystick", "sunglass", "loupe", "projector", "modem", "hard_disc", "mouse", "keyboard",
                "potpie", "french_loaf", "bagel", "pretzel", "burrito", "hotdog", "pizza",
                "meat_loaf", "guacamole", "ice_cream", "pomegranate", "fig", "lemon", "strawberry",
                "orange", "banana", "apple", "pineapple", "jackfruit", "head_cabbage", "broccoli", 
                "cauliflower", "zucchini", "spaghetti_squash", "acorn_squash", "butternut_squash", 
                "human" , "person", "man", "woman", "child", "boy", "girl", "baby", "teenager", 
                "adult", "elderly", "teen", "toddler", "infant", "adolescent", "youth", "senior", "grandparent",
                "grandchild", "parent", "sibling", "cousin", "bread", "cake", "cookie", "brownie", "muffin",
                  "croissant", "danish", "baguette", "roll", "roti", "naan", "tortilla", "pita", "flatbread", 
                  "focaccia", "ciabatta", "brioche", "scone", "pretzel", "biscuit", "cracker", 
                  "waffle", "pancake", "crepe", "blini", "dumpling",
                  "samosa", "spring_roll", "egg_roll", "empanada","fingers", "finger_food", 
                  "appetizer", "snack", "hors_d'oeuvre", "canape", "tapas", "antipasto", "mezze", 
                  "dim_sum", "bruschetta", "Fruit", "vegetable", "pork", "beef", "chicken", "lamb", 
                  "tv", "television", "monitor", "screen", "display", "projector", "laptop",
                    "computer", "tablet", "smartphone", "cellphone", "mobile_phone", "camera",
                      "camcorder", "video_camera", "drone" "dinasaur", "fossil", "skeleton", "bone", 
                      "skull", "tooth", "claw", "horn", "antler","marble", "granite", "limestone", "sandstone", "slate", "basalt", "quartz", "crystal",
                      "crocodile", "alligator", "lizard", "snake", "turtle", "tortoise", "frog", "toad", "salamander",
            }

        # 2. A non-fish word in the top 3 -> reject, unless the species model is
        #    confident this is one of our fish.
        if species_conf < SPECIES_VETO_CONF:
            for _, name, conf in top3:
                if any(kw in name.lower() for kw in NON_FISH_KEYWORDS):
                    return True, name.replace("_", " ").title(), round(float(conf) * 100, 1)

        # 3. No word matched (e.g. a horse seen as "dingo"): reject when ImageNet
        #    sees almost no fish and the species model is unsure too.
        fish_mass = float(probs[IMAGENET_FISH_CLASSES].sum())
        if fish_mass < MAX_FISH_MASS_FOR_CATCHALL and species_conf < MAX_SPECIES_CONF_FOR_CATCHALL:
            _, name, conf = top3[0]
            return True, name.replace("_", " ").title(), round(float(conf) * 100, 1)
        return False, None, 0.0

    def estimate_shelf_life(self, fresh_probability: float, species_key: str) -> Dict[str, Any]:
        p = max(0.0, min(1.0, float(fresh_probability)))

        if p >= 0.85:
            refrig_hours = int(round(120 + (p - 0.85) / 0.15 * 48))  # 120 - 168 hours (~5 to 7 days)
            ambient_hours = int(round(12 + (p - 0.85) / 0.15 * 6))   # 12 - 18 hours
            status_category = "Optimal Fresh"
            guidance = "Prime premium quality. High freshness score. Excellent for cooking immediately or freezing for long-term storage."
        elif p >= 0.65:
            refrig_hours = int(round(72 + (p - 0.65) / 0.20 * 48))   # 72 - 120 hours (~3 to 5 days)
            ambient_hours = int(round(6 + (p - 0.65) / 0.20 * 6))    # 6 - 12 hours
            status_category = "Good / Consume Soon"
            guidance = "Safe for consumption with good quality. Recommended to cook within 24-48 hours. Keep chilled on ice (0-4°C)."
        elif p >= 0.50:
            refrig_hours = int(round(24 + (p - 0.50) / 0.15 * 48))   # 24 - 72 hours (~1 to 3 days)
            ambient_hours = int(round(2 + (p - 0.50) / 0.15 * 4))    # 2 - 6 hours
            status_category = "Fair / Expiring"
            guidance = "Early signs of degradation. Consume immediately today. Thoroughly wash with cold water and cook with high heat."
        else:
            refrig_hours = 0
            ambient_hours = 0
            status_category = "Spoiled / Unsafe"
            guidance = "Bacterial degradation detected. Fish is spoiled and unsafe for consumption. Discard immediately to prevent foodborne illness."

        return {
            "estimated_refrigerated_hours": refrig_hours,
            "estimated_refrigerated_days": round(refrig_hours / 24.0, 1),
            "estimated_ambient_hours": ambient_hours,
            "status_category": status_category,
            "storage_guidance": guidance,
        }

    def predict(self, image_bytes: bytes, filename: str = "upload.jpg") -> Dict[str, Any]:
        with self._lock:
            return self._predict(image_bytes, filename)

    def _predict(self, image_bytes: bytes, filename: str) -> Dict[str, Any]:
        if self.species_model is None or self.freshness_model is None:
            raise RuntimeError("Models not loaded properly.")

        with Image.open(io.BytesIO(image_bytes)) as pil_img:
            rgb = pil_img.convert("RGB").resize(DEFAULT_IMAGE_SIZE)
            batch = np.expand_dims(np.array(rgb, dtype=np.float32), axis=0)

        # 1. Species Inference (first: its confidence helps the gatekeeper decide)
        species_preds = self.species_model(batch)[0][0]
        top_idx = int(np.argmax(species_preds))
        species_key = self.species_labels[top_idx]
        species_conf = float(species_preds[top_idx])
        species_info = SPECIES_METADATA_MAP.get(species_key, {})

        # 2. Gatekeeper Check (is this a fish at all?)
        is_non_fish, detected_name, obj_conf = self.check_gatekeeper(batch, species_conf)
        if is_non_fish:
            return {
                "image_file": filename,
                "status": "REJECTED",
                "is_fish": False,
                "reason": "Non-fish image detected.",
                "message": "No clear fish detected in this image. Please upload a clear, close-up photo of a whole raw fish.",
                "recommendation": "Place the whole raw fish in the photo: clear, close-up and in good light."
            }

        top_indices = np.argsort(species_preds)[::-1][:3]
        top_species_ranking = [
            {
                "species": self.species_labels[idx],
                "display_name": SPECIES_METADATA_MAP.get(self.species_labels[idx], {}).get("display_name", self.species_labels[idx]),
                "confidence": round(float(species_preds[idx]) * 100, 2),
            }
            for idx in top_indices
        ]

        # 3. Freshness Inference
        freshness_raw = float(self.freshness_model(batch)[0].reshape(-1)[0])
        spoiled_idx = self.freshness_labels.index("spoiled") if "spoiled" in self.freshness_labels else 1
        spoiled_prob = freshness_raw if spoiled_idx == 1 else (1.0 - freshness_raw)
        fresh_prob = 1.0 - spoiled_prob
        is_fresh = fresh_prob >= 0.50
        freshness_label = "Fresh" if is_fresh else "Spoiled"
        freshness_confidence = (fresh_prob if is_fresh else spoiled_prob) * 100

        # 4. Shelf-Life Engine
        shelf_life = self.estimate_shelf_life(fresh_prob, species_key)

        return {
            "image_file": filename,
            "status": "SUCCESS",
            "is_fish": True,
            "species_detection": {
                "predicted_species": species_key,
                "display_name": species_info.get("display_name", species_key),
                "local_name": species_info.get("local_name", "N/A"),
                "scientific_name": species_info.get("scientific_name", "N/A"),
                "category": species_info.get("category", "N/A"),
                "typical_market_price_pkr": species_info.get("typical_market_price_pkr", 700),
                "description": species_info.get("description", ""),
                "confidence_percent": round(species_conf * 100, 2),
                "is_uncertain": bool(species_conf * 100 < 65.0),
                "is_unknown_species": bool(species_conf < UNKNOWN_SPECIES_THRESHOLD),
                "top_predictions": top_species_ranking,
            },
            "freshness_detection": {
                "status": freshness_label,
                "is_fresh": is_fresh,
                "confidence_percent": round(freshness_confidence, 2),
                "freshness_probability": round(fresh_prob, 4),
                "quality_grade": shelf_life["status_category"],
            },
            "shelf_life_estimation": {
                "storage_refrigerated_hours": shelf_life["estimated_refrigerated_hours"],
                "storage_refrigerated_days": shelf_life["estimated_refrigerated_days"],
                "storage_ambient_hours": shelf_life["estimated_ambient_hours"],
                "recommendation": shelf_life["storage_guidance"],
            }
        }











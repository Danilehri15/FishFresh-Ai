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

# Used only when SpeciesJudge (below) is switched off or its files are missing:
# below this top-1 confidence of the first network the fish is "unknown". That
# network can only choose among 8 fish, so most other fish still got a name.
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

# --- Fish / not-fish check (models/fish_gate.json) ---
# Three linear layers on MobileNetV3Large's 1280-d image features, trained on
# about 20,000 photos: people, hands, phones, 700 kinds of things, sea animals
# and 600 kinds of fish, also turned, dark, blurry and grainy. One layer knows
# people and things, one crabs, lobsters and shrimps, one other sea animals
# (not dolphins and whales: turning them away cost too many real fish). Every
# layer must say "a fish", so the least sure one counts. The phone app uses the
# same check (assets/models/fish_check.tflite).
# A photo is a fish if the check says so, OR ImageNet's top-1 label is a fish
# category (keeps more fish species we were never trained on) AND the check
# gives it at least TOP1_FISH_MIN_SCORE. That second condition stops human
# faces: ImageNet calls many face close-ups "tench" (its tench photos are
# mostly anglers holding the fish).
# On photos kept out of the training, compared with the one layer before: no
# selfie gets through (before 1.0%), other things 1.4% (before 2.4%), fish of
# other species 92% (before 81%), photos from fish markets 99% (before 92%).
FISH_GATE_PATH_NAME = "fish_gate.json"
TOP1_FISH_MIN_SCORE = 0.15

# From this freshness (0 to 1) a fish counts as fresh; from 0.5 it is "eat soon",
# below that it is spoiled. The app uses the same number (scan_labels.dart).
FRESH_FROM = 0.65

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


def _softmax(z: np.ndarray) -> np.ndarray:
    e = np.exp(z - z.max(axis=-1, keepdims=True))
    return e / e.sum(axis=-1, keepdims=True)


# Sharpness of the 6 sharpest of 64 parts of the photo. 99% of normal photos score
# above 5.9; the same photos blurred on purpose score below 3.
BLURRY_BELOW = 5.0
DARK_BELOW = 60  # brightness (0-255) of the brightest 1% of the photo


def photo_problem(photo: Image.Image) -> Optional[str]:
    """A short note when nobody could judge the freshness from this photo."""
    grey = photo.convert("L")
    scale = 400 / max(grey.size)
    grey = grey.resize([max(24, round(side * scale)) for side in grey.size], Image.LANCZOS)
    a = np.asarray(grey, dtype=np.float32)
    if np.quantile(a, 0.99) < DARK_BELOW:
        return "The photo is too dark. Take one in good light to check the freshness."
    edges = 4 * a[1:-1, 1:-1] - a[:-2, 1:-1] - a[2:, 1:-1] - a[1:-1, :-2] - a[1:-1, 2:]
    parts = [part.std() for row in np.array_split(edges, 8, axis=0) for part in np.array_split(row, 8, axis=1)]
    if np.mean(np.sort(parts)[-6:]) < BLURRY_BELOW:
        return "The photo is blurry. Take a clear one to check the freshness."
    return None


def fish_part(box: List[float], w: int, h: int) -> Tuple[float, float, float, float]:
    """Left, top, right, bottom (pixels) of the fish with a little room around it,
    not longer than 1.6 : 1. Without a clear fish: the middle of the photo."""
    sure, x0, y0, x1, y1 = box
    if sure < 0.5 or x1 - x0 < 0.08 or y1 - y0 < 0.04:
        return 0.09 * w, 0.09 * h, 0.91 * w, 0.91 * h
    dx, dy = (x1 - x0) * 0.07, (y1 - y0) * 0.07
    x0, x1 = max(0.0, x0 - dx) * w, min(1.0, x1 + dx) * w
    y0, y1 = max(0.0, y0 - dy) * h, min(1.0, y1 + dy) * h
    width, height = min(w, max(x1 - x0, (y1 - y0) / 1.6)), min(h, max(y1 - y0, (x1 - x0) / 1.6))
    left = min(max(0.0, (x0 + x1 - width) / 2), w - width)
    top = min(max(0.0, (y0 + y1 - height) / 2), h - height)
    return left, top, left + width, top + height


class SpeciesJudge:
    """Names the fish, or says that it is none of ours.

    It combines three opinions:
      1. the first species network (8 answers);
      2. a newer network that knows 13 fish. It was also trained on photos of about
         1,800 other kinds of fish, so it can answer "another fish". It looks twice: at the
         whole photo and at the fish alone;
      3. a small layer on the features the fish check already has.
    How far each opinion is trusted, for each fish, was learned on photos that
    none of them was trained on (models/species_judge.npz).
    """

    def __init__(self, folder: Path):
        self.network = TFLiteModel(folder / "species_open.tflite")
        with np.load(folder / "species_judge.npz") as z:
            self.labels = [str(name) for name in z["labels"]]
            self.d = {k: z[k].astype(np.float32) for k in z.files if k != "labels"}
        self.unknown_from = float(os.getenv("SPECIES_UNKNOWN_FROM", float(self.d["unknown_from"])))

    def _signals(self, p: np.ndarray) -> np.ndarray:
        """The network also knows families of look-alikes (other carps, mackerels,
        shads ...). They count as another fish. Other croakers count as Mushka,
        because shops sell many kinds under that name -> logs of our fish + other."""
        p = p @ self.d["merge"]
        other = np.clip(p[-1], 1e-4, 1 - 1e-4)
        return np.append(np.log(np.clip(p, 1e-4, 1)), np.log(other / (1 - other)))

    def _third_opinion(self, features: np.ndarray) -> np.ndarray:
        x = (features - self.d["mean"]) / self.d["spread"]
        hidden = np.maximum(np.einsum("nij,i->nj", self.d["w1"], x) + self.d["b1"], 0)
        return _softmax(np.einsum("nij,ni->nj", self.d["w2"], hidden) + self.d["b2"]).mean(axis=0)

    def __call__(self, first: np.ndarray, whole: np.ndarray, fish: np.ndarray, features: np.ndarray) -> np.ndarray:
        """Chance of each of our fish (in the order of self.labels), then the chance of another fish."""
        x = np.concatenate([self._signals(self.network(whole)[0][0]), self._signals(self.network(fish)[0][0]),
                            np.log(np.clip(first, 1e-4, 1)), [first.max()],
                            self._signals(self._third_opinion(features))])
        return _softmax((x - self.d["mix_mean"]) / self.d["mix_spread"] @ self.d["mix_w"] + self.d["mix_b"])

    def is_drawing(self, features: np.ndarray) -> bool:
        """Drawings, cartoons and icons of a fish (learned on 1,492 of them)."""
        z = float(features @ self.d["draw_w"] + self.d["draw_b"])
        return 1 / (1 + np.exp(-np.clip(z, -30, 30))) >= self.d["draw_from"]

    def is_sea_animal(self, features: np.ndarray, other_fish: float) -> bool:
        """Dolphins, squid, penguins ... look like fish to the fish check. They are
        turned away only when they do not look like one of our fish either."""
        z = float(features @ self.d["sea_w"] + self.d["sea_b"])
        limit = self.d["sea_from"][0] if other_fish >= self.unknown_from else self.d["sea_from"][1]
        return 1 / (1 + np.exp(-np.clip(z, -30, 30))) >= limit


class FreshnessJudge:
    """How spoiled is the fish? Judged from the fish alone.

    A small network first finds the fish in the photo; only that part goes to
    the freshness network. The older network saw the whole photo and leaned on
    the table or ice around the fish, so it failed on photos from other places.
    """

    def __init__(self, folder: Path):
        self.finder = TFLiteModel(folder / "fish_finder.tflite")
        self.network = TFLiteModel(folder / "freshness_fish.tflite")

    def look(self, photo: Image.Image) -> List[float]:
        """[how sure, left, top, right, bottom], all 0 to 1 over the photo."""
        small = photo.resize(DEFAULT_IMAGE_SIZE, Image.BILINEAR, reducing_gap=2)
        return [float(v) for v in self.finder(np.asarray(small, dtype=np.float32)[None])[0][0]]

    def find(self, photo: Image.Image, box: Optional[List[float]] = None) -> Optional[Tuple[float, float, float, float]]:
        """Left, top, right, bottom of the fish in pixels, with a little room."""
        sure, x0, y0, x1, y1 = box or self.look(photo)
        if sure < 0.5 or x1 - x0 < 0.08 or y1 - y0 < 0.04:
            return None
        w, h = photo.size
        dx, dy = (x1 - x0) * 0.08, (y1 - y0) * 0.08
        return max(0.0, x0 - dx) * w, max(0.0, y0 - dy) * h, min(1.0, x1 + dx) * w, min(1.0, y1 + dy) * h

    def __call__(self, photo: Image.Image, box: Optional[List[float]] = None) -> float:
        """Chance (0 to 1) that the fish is spoiled, from two looks at it: the
        whole fish and its middle. One look called more fresh fish spoiled."""
        x0, y0, x1, y1 = self.find(photo, box) or (0, 0, *photo.size)
        dx, dy = (x1 - x0) * 0.12, (y1 - y0) * 0.12
        odds = 0.0
        for part in ((x0, y0, x1, y1), (x0 + dx, y0 + dy, x1 - dx, y1 - dy)):
            fish = photo.resize(DEFAULT_IMAGE_SIZE, Image.BICUBIC, box=part, reducing_gap=2)
            p = float(self.network(np.asarray(fish, dtype=np.float32)[None])[0].reshape(-1)[0])
            p = min(max(p, 1e-6), 1 - 1e-6)
            odds += np.log(p / (1 - p)) / 2
        return float(1 / (1 + np.exp(-odds)))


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
        "display_name": "Silver Barb",
        "local_name": "Java Barb",
        "scientific_name": "Barbonymus gonionotus",
        "category": "Freshwater Barb",
        "typical_market_price_pkr": 600,
        "description": "A shiny river fish from South-East Asia that is farmed in many countries. Lean and mild, with fine bones."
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
    },
    "catla": {
        "display_name": "Thaila / Catla",
        "local_name": "Thaila",
        "scientific_name": "Labeo catla",
        "category": "Freshwater Major Carp",
        "typical_market_price_pkr": 800,
        "description": "A big river and farm carp with a large head and large silver scales. Soft, rich meat, popular in curries and fried."
    },
    "mushka": {
        "display_name": "Mushka / Croaker",
        "local_name": "Mushka",
        "scientific_name": "Otolithes ruber",
        "category": "Arabian Sea Fish",
        "typical_market_price_pkr": 1550,
        "description": "A silver croaker from the Karachi coast; shops sell several kinds of croaker as Mushka. White, soft meat with few bones, often sold as boneless fillets."
    },
    "palla": {
        "display_name": "Palla / Hilsa",
        "local_name": "Palla",
        "scientific_name": "Tenualosa ilisha",
        "category": "River and Sea Shad",
        "typical_market_price_pkr": 3800,
        "description": "The famous fish of the River Indus in Sindh. Very rich and full of flavour, but with many fine bones."
    },
    "surmai": {
        "display_name": "Surmai / King Fish",
        "local_name": "Surmai",
        "scientific_name": "Scomberomorus commerson",
        "category": "Large Sea Mackerel",
        "typical_market_price_pkr": 1800,
        "description": "One of Pakistan's favourite sea fish: long and silver with thin dark bars. Firm slices with almost no small bones, great fried or grilled."
    },
    "trout": {
        "display_name": "Trout",
        "local_name": "Trout",
        "scientific_name": "Oncorhynchus mykiss / Salmo trutta",
        "category": "Cold-water River Fish",
        "typical_market_price_pkr": 2650,
        "description": "Cold-water fish from the rivers and farms of Swat, Kaghan and Gilgit-Baltistan (rainbow and brown trout). Spotted skin and tender, mild meat."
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
        self.judge: Optional[SpeciesJudge] = None
        self.freshness_judge: Optional[FreshnessJudge] = None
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

        # FRESHNESS_JUDGE=off on the server goes back to the older network.
        if os.getenv("FRESHNESS_JUDGE", "on").lower() != "off":
            try:
                judge = FreshnessJudge(MODELS_DIR)
                judge(Image.new("RGB", DEFAULT_IMAGE_SIZE))  # it must also run here, not only load
                self.freshness_judge = judge
                print("[AI Engine] Loaded the freshness judge")
            except Exception as e:
                print(f"[AI Engine] Freshness judge not available, older network used: {e}")

        if self.freshness_judge is None and fr_path.exists() and fr_meta_path.exists():
            self.freshness_model = TFLiteModel(fr_path)
            self.freshness_labels = json.loads(fr_meta_path.read_text(encoding="utf-8"))["labels"]
            print("[AI Engine] Loaded Freshness Model")

        try:
            # One pass gives both the 1280-d features and the ImageNet probabilities.
            self.gatekeeper_model = TFLiteModel(MODELS_DIR / "fish_gate_mobilenetv3.tflite")
            print("[AI Engine] Loaded General Vision Gatekeeper Model")
            gate = json.loads((MODELS_DIR / FISH_GATE_PATH_NAME).read_text(encoding="utf-8"))
            layers = gate.get("layers") or [gate]
            self.fish_gate_w = np.asarray([l["weights"] for l in layers], dtype=np.float32)
            self.fish_gate_b = np.asarray([l["bias"] for l in layers], dtype=np.float32)
            self.fish_gate_threshold = float(gate["threshold"])
            print(f"[AI Engine] Loaded the fish / not-fish check ({len(layers)} layers)")
        except Exception as e:
            print(f"[AI Engine] Notice on Gatekeeper: {e}")

        # SPECIES_JUDGE=off on the server goes back to the first network alone.
        if os.getenv("SPECIES_JUDGE", "on").lower() != "off":
            try:
                self.judge = SpeciesJudge(MODELS_DIR)
                print("[AI Engine] Loaded the species judge")
            except Exception as e:
                print(f"[AI Engine] Species judge not available, first network only: {e}")

        # Warm up so the first user scan is quick.
        try:
            dummy = np.zeros((1, 224, 224, 3), dtype=np.float32)
            for m in (self.species_model, self.freshness_model, self.gatekeeper_model, self.judge and self.judge.network):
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

    def check_gatekeeper(self, features: Optional[np.ndarray], probs: Optional[np.ndarray],
                         species_conf: float) -> Tuple[bool, Optional[str], float]:
        """Return (is_non_fish, detected_label, label_confidence_percent).

        `species_conf` is the first network's top-1 confidence for the same photo.
        """
        if probs is None:
            return False, None, 0.0
        if self.fish_gate_w is not None:
            return self.fish_gate_decision(features, probs)
        # Fallback (fish_gate.json missing): the older word-list rules.
        return self.gatekeeper_decision(probs, species_conf)

    def fish_gate_score(self, features: np.ndarray) -> float:
        # Every layer must say "a fish": one knows people and things, one crabs, one other sea animals.
        z = float(np.min(self.fish_gate_w @ features.astype(np.float32) + self.fish_gate_b))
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
        """How long raw fish may be kept, from official food-safety advice:
          - fridge at 0-4 C: 1 to 2 days, then cook or freeze it (US FDA, USDA);
          - outside: 2 hours at most, 1 hour when it is hotter than 32 C (US FDA).
        Fresh fish gets the upper number, fish that is no longer at its best the
        lower one. The advice is the same for all our fish.
        https://www.fda.gov/food/buy-store-serve-safe-food/selecting-and-serving-fresh-and-frozen-seafood-safely
        """
        p = max(0.0, min(1.0, float(fresh_probability)))

        if p >= FRESH_FROM:
            refrig_hours, ambient_hours = 48, 2
            status_category = "Optimal Fresh" if p >= 0.85 else "Good"
            guidance = ("Keep it in the coldest part of the fridge (0-4°C) and cook it within 2 days, "
                        "or freeze it today. In hot weather (above 32°C) do not leave it outside for more than 1 hour.")
        elif p >= 0.50:
            refrig_hours, ambient_hours = 24, 1
            status_category = "Fair / Eat soon"
            guidance = "It is no longer at its best. Keep it in the fridge (0-4°C) and cook it today, well done."
        else:
            refrig_hours = 0
            ambient_hours = 0
            status_category = "Spoiled / Unsafe"
            guidance = "This fish looks spoiled. Do not eat it: cooking does not make spoiled fish safe."

        return {
            "estimated_refrigerated_hours": refrig_hours,
            "estimated_refrigerated_days": round(refrig_hours / 24.0, 1),
            "estimated_ambient_hours": ambient_hours,
            "status_category": status_category,
            "storage_guidance": guidance,
        }

    def find_fish(self, image_bytes: bytes) -> Optional[List[float]]:
        """[sure, left, top, right, bottom] of the fish, for the border on the website.

        "sure" is 0 when the fish check says there is no fish, so people and things get no
        border. The phone app does both steps itself.
        """
        if self.freshness_judge is None:
            return None
        with Image.open(io.BytesIO(image_bytes)) as pil_img:
            photo = pil_img.convert("RGB")
        with self._lock:
            fish = [round(v, 4) for v in self.freshness_judge.look(photo)]
            if self.gatekeeper_model is not None and self.fish_gate_w is not None:
                if self.fish_gate_decision(*self._gate_outputs(self._batch(photo)))[0]:
                    fish[0] = 0.0
            return fish

    def predict(self, image_bytes: bytes, filename: str = "upload.jpg") -> Dict[str, Any]:
        with self._lock:
            return self._predict(image_bytes, filename)

    @staticmethod
    def _batch(photo: Image.Image, box: Optional[Tuple[float, float, float, float]] = None) -> np.ndarray:
        return np.asarray(photo.resize(DEFAULT_IMAGE_SIZE, box=box), dtype=np.float32)[None]

    def _predict(self, image_bytes: bytes, filename: str) -> Dict[str, Any]:
        if self.species_model is None or (self.freshness_judge is None and self.freshness_model is None):
            raise RuntimeError("Models not loaded properly.")

        with Image.open(io.BytesIO(image_bytes)) as pil_img:
            photo = pil_img.convert("RGB")
        note = photo_problem(photo)
        batch = self._batch(photo)

        # 1. The first species network, and the general features of the photo
        species_preds = self.species_model(batch)[0][0]
        features = probs = None
        if self.gatekeeper_model is not None:
            try:
                # MobileNetV3 has its own input scaling built in: raw 0-255 pixels go in.
                features, probs = self._gate_outputs(batch)
            except Exception as e:
                print(f"[Gatekeeper Error] {e}")

        # 2. Is this a fish at all?
        is_non_fish, _, _ = self.check_gatekeeper(features, probs, float(species_preds.max()))

        # 3. Which fish is it, or is it another one?
        labels = self.species_labels
        is_unknown = bool(species_preds.max() < UNKNOWN_SPECIES_THRESHOLD)
        is_drawing = False
        box = self.freshness_judge.look(photo) if self.freshness_judge is not None and not is_non_fish else None
        if self.judge is not None and features is not None and not is_non_fish:
            try:
                fish = self._batch(photo, box=fish_part(box or [0.0] * 5, *photo.size))
                chances = self.judge(species_preds, batch, fish, features)
                other = float(chances[-1])
                is_drawing = note is None and self.judge.is_drawing(features)
                is_non_fish = is_drawing or self.judge.is_sea_animal(features, other)
                is_unknown = other >= self.judge.unknown_from
                species_preds, labels = chances[:-1], self.judge.labels
            except Exception as e:  # the first network's answer still counts
                print(f"[Species Judge Error] {e}")

        top_idx = int(np.argmax(species_preds))
        species_key = labels[top_idx]
        species_conf = float(species_preds[top_idx])
        species_info = SPECIES_METADATA_MAP.get(species_key, {})

        if is_non_fish:
            message = "No clear fish detected in this image. Please upload a clear, close-up photo of a whole raw fish."
            if is_drawing:
                message = "Please take a clear photo. Show the whole fish, up close and in good light."
            return {
                "image_file": filename,
                "status": "REJECTED",
                "is_fish": False,
                "reason": "drawing" if is_drawing else "Non-fish image detected.",
                "message": message,
                "photo_note": note,
                "recommendation": "Place the whole raw fish in the photo: clear, close-up and in good light."
            }

        top_indices = np.argsort(species_preds)[::-1][:3]
        top_species_ranking = [
            {
                "species": labels[idx],
                "display_name": SPECIES_METADATA_MAP.get(labels[idx], {}).get("display_name", labels[idx]),
                "confidence": round(float(species_preds[idx]) * 100, 2),
            }
            for idx in top_indices
        ]

        # 4. Freshness Inference
        if self.freshness_judge is not None:
            spoiled_prob = self.freshness_judge(photo, box)
        else:
            freshness_raw = float(self.freshness_model(batch)[0].reshape(-1)[0])
            spoiled_idx = self.freshness_labels.index("spoiled") if "spoiled" in self.freshness_labels else 1
            spoiled_prob = freshness_raw if spoiled_idx == 1 else (1.0 - freshness_raw)
        fresh_prob = 1.0 - spoiled_prob
        is_fresh = fresh_prob >= 0.50
        freshness_label = "Fresh" if is_fresh else "Spoiled"
        freshness_confidence = (fresh_prob if is_fresh else spoiled_prob) * 100

        # 5. Shelf-Life Engine
        shelf_life = self.estimate_shelf_life(fresh_prob, species_key)

        result = {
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
                "is_unknown_species": is_unknown,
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
        if note:  # not saved and not on the heatmap, because only SUCCESS is
            result.update(status="UNCLEAR_PHOTO", photo_note=note)
        return result











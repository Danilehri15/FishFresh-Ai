"""AI cross-check of the local species / freshness models using Gemini vision.

The local TensorFlow models run first. The same photo is then sent to Gemini,
which identifies the species (restricted to the app's supported classes) and
judges freshness from visual cues. When Gemini is confident, its answer is used
as the final result and any disagreement with the local model is recorded.

Needs GEMINI_API_KEY. If the key is missing or Gemini is unreachable, the local
model's result is returned unchanged.
"""
import base64
import io
import json
import os
import ssl
import time
import urllib.error
import urllib.request
from typing import Any, Dict, List, Optional

import certifi
from PIL import Image

API_URL = "https://generativelanguage.googleapis.com/v1beta/models/{model}:generateContent"
DEFAULT_MODELS = ["gemini-3.8-flash", "gemini-3.7-flash", "gemini-flash-latest", "gemini-3.5-flash"]
TIMEOUT_SECONDS = 20        # one Gemini call
TOTAL_BUDGET_SECONDS = 30   # all fallbacks together, so a scan never hangs

# Gemini's answer overrides the local model only at or above these confidences.
SPECIES_OVERRIDE_MIN = 60.0
FRESHNESS_OVERRIDE_MIN = 60.0
NOT_FISH_REJECT_MIN = 85.0
FISH_RESCUE_MIN = 80.0

RESPONSE_SCHEMA = {
    "type": "OBJECT",
    "properties": {
        "is_fish": {"type": "BOOLEAN"},
        "is_fish_confidence": {"type": "NUMBER"},
        "species_key": {"type": "STRING"},
        "species_confidence": {"type": "NUMBER"},
        "is_fresh": {"type": "BOOLEAN"},
        "freshness_score": {"type": "NUMBER"},
        "freshness_confidence": {"type": "NUMBER"},
        "visual_evidence": {"type": "ARRAY", "items": {"type": "STRING"}},
        "reasoning": {"type": "STRING"},
    },
    "required": ["is_fish", "is_fish_confidence", "species_key", "species_confidence",
                 "is_fresh", "freshness_score", "freshness_confidence", "visual_evidence", "reasoning"],
}


def _prompt(species_map: Dict[str, Dict[str, Any]]) -> str:
    lines = "\n".join(
        f'- "{key}": {info.get("display_name")} ({info.get("scientific_name")}), {info.get("category")}'
        for key, info in species_map.items()
    )
    return f"""You are an expert ichthyologist and seafood quality inspector in Pakistan.
Examine the photo and answer as JSON.

1. is_fish: is there a real fish (whole fish, fish head, eye, gills or fillet) in the photo?
   is_fish_confidence: 0-100.
2. species_key: which of these species is it? Answer with the exact key:
{lines}
   Use "other" if it is a fish but none of these, and "not_fish" if there is no fish.
   species_confidence: 0-100.
3. Freshness, judged only from what is visible:
   - Fresh: clear, bright, bulging eyes; bright red/pink gills; shiny, firm, moist skin;
     scales tightly attached; no discoloration or slime.
   - Spoiled: cloudy, grey or sunken eyes; brown/grey/dark gills; dull, dry or slimy skin;
     loose scales; discoloration, bruising or bloating.
   is_fresh: true/false. freshness_score: 0.0 (clearly spoiled) to 1.0 (very fresh).
   freshness_confidence: 0-100.
4. visual_evidence: 2-4 short observations you relied on (eyes, gills, skin, shape, fins...).
5. reasoning: one or two sentences.

Be strict and honest: lower your confidence when the image is blurry, partial or ambiguous."""


def _shrink(image_bytes: bytes, max_side: int = 768) -> bytes:
    with Image.open(io.BytesIO(image_bytes)) as img:
        img = img.convert("RGB")
        img.thumbnail((max_side, max_side))
        out = io.BytesIO()
        img.save(out, format="JPEG", quality=88)
        return out.getvalue()


class AIVerifier:
    def __init__(self, species_map: Dict[str, Dict[str, Any]]):
        self.species_map = species_map
        self.api_key = os.getenv("GEMINI_API_KEY", "").strip()
        custom = os.getenv("GEMINI_MODEL", "").strip()
        self.models: List[str] = ([custom] if custom else []) + [m for m in DEFAULT_MODELS if m != custom]
        self.ssl_context = ssl.create_default_context(cafile=certifi.where())
        self.prompt = _prompt(species_map)
        self._cooldown_until: Dict[str, float] = {}
        print(f"[AIVerifier] {'enabled' if self.api_key else 'DISABLED (no GEMINI_API_KEY)'}")

    @property
    def enabled(self) -> bool:
        return bool(self.api_key)

    # ------------------------------------------------------------------ Gemini

    def analyze(self, image_bytes: bytes) -> Optional[Dict[str, Any]]:
        """Ask Gemini about the photo. Returns its parsed answer, or None on failure."""
        if not self.enabled:
            return None
        try:
            jpeg = _shrink(image_bytes)
        except Exception as e:
            print(f"[AIVerifier] Could not read image: {e}")
            return None
        body = json.dumps({
            "contents": [{"parts": [
                {"text": self.prompt},
                {"inline_data": {"mime_type": "image/jpeg", "data": base64.b64encode(jpeg).decode()}},
            ]}],
            "generationConfig": {
                "temperature": 0,
                "responseMimeType": "application/json",
                "responseSchema": RESPONSE_SCHEMA,
            },
        }).encode()

        deadline = time.time() + TOTAL_BUDGET_SECONDS
        for model in self.models:
            if self._cooldown_until.get(model, 0) > time.time():
                continue  # out of quota / busy recently -> don't waste the user's time
            remaining = deadline - time.time()
            if remaining < 4:
                break
            req = urllib.request.Request(
                API_URL.format(model=model), data=body,
                headers={"Content-Type": "application/json", "x-goog-api-key": self.api_key})
            try:
                with urllib.request.urlopen(req, timeout=min(TIMEOUT_SECONDS, remaining),
                                            context=self.ssl_context) as resp:
                    data = json.loads(resp.read().decode("utf-8"))
                text = data["candidates"][0]["content"]["parts"][0]["text"]
                answer = json.loads(text)
                answer["model"] = data.get("modelVersion") or model
                return answer
            except urllib.error.HTTPError as e:
                if e.code in (400, 401, 403):
                    print(f"[AIVerifier] {model} HTTP {e.code} (bad key or request); AI check skipped")
                    return None
                # 429 = quota used up (free tier: 20 images/day/model), 503 = busy, 404 = retired.
                pause = {429: self._retry_delay(e), 404: 24 * 3600}.get(e.code, 60)
                self._cooldown_until[model] = time.time() + pause
                print(f"[AIVerifier] {model} HTTP {e.code}; pausing it {int(pause)}s, trying next model")
            except Exception as e:
                self._cooldown_until[model] = time.time() + 30
                print(f"[AIVerifier] {model} failed: {e}; trying next model")
        return None

    @staticmethod
    def _retry_delay(err: urllib.error.HTTPError) -> float:
        """Seconds until a 429'd model may be used again (from Google's retryDelay)."""
        try:
            details = json.loads(err.read().decode("utf-8"))["error"].get("details", [])
            for d in details:
                if "retryDelay" in d:
                    return min(float(str(d["retryDelay"]).rstrip("s")), 12 * 3600)
        except Exception:
            pass
        return 15 * 60

    # ------------------------------------------------------------------ merge

    def says_fish(self, ai: Optional[Dict[str, Any]]) -> bool:
        return bool(ai and ai.get("is_fish") and float(ai.get("is_fish_confidence", 0)) >= FISH_RESCUE_MIN
                    and ai.get("species_key") in self.species_map)

    def says_not_fish(self, ai: Optional[Dict[str, Any]]) -> bool:
        return bool(ai and not ai.get("is_fish") and float(ai.get("is_fish_confidence", 0)) >= NOT_FISH_REJECT_MIN)

    def apply(self, result: Dict[str, Any], ai: Optional[Dict[str, Any]], shelf_life_fn,
              rescued_from_gatekeeper: bool = False) -> Dict[str, Any]:
        """Merge Gemini's answer into a SUCCESS result from the local models."""
        if result.get("status") != "SUCCESS":
            return result
        sp = result["species_detection"]
        fr = result["freshness_detection"]
        model_species, model_species_conf = sp["predicted_species"], sp["confidence_percent"]
        model_fresh, model_fresh_prob = fr["is_fresh"], fr["freshness_probability"]

        verification: Dict[str, Any] = {
            "provider": "Google Gemini",
            "available": ai is not None,
            "model_prediction": {
                "species": model_species,
                "species_display_name": sp["display_name"],
                "species_confidence": model_species_conf,
                "is_fresh": model_fresh,
                "freshness_probability": model_fresh_prob,
            },
            "species_corrected": False,
            "freshness_corrected": False,
            "rescued_from_gatekeeper": rescued_from_gatekeeper,
        }
        if ai is None:
            verification["summary"] = "AI verification unavailable; showing the on-device model result."
            result["ai_verification"] = verification
            return result

        ai_species = ai.get("species_key")
        ai_species_conf = max(0.0, min(100.0, float(ai.get("species_confidence", 0))))
        ai_fresh = bool(ai.get("is_fresh"))
        ai_fresh_conf = max(0.0, min(100.0, float(ai.get("freshness_confidence", 0))))
        ai_score = max(0.0, min(1.0, float(ai.get("freshness_score", 0.5))))
        verification.update({
            "model": ai.get("model"),
            "ai_species": ai_species,
            "ai_species_confidence": round(ai_species_conf, 1),
            "ai_is_fresh": ai_fresh,
            "ai_freshness_confidence": round(ai_fresh_conf, 1),
            "visual_evidence": [str(x) for x in (ai.get("visual_evidence") or [])][:4],
            "reasoning": str(ai.get("reasoning") or ""),
        })

        # ---- species
        if ai_species in self.species_map and ai_species_conf >= SPECIES_OVERRIDE_MIN:
            if ai_species != model_species:
                info = self.species_map[ai_species]
                sp.update({
                    "predicted_species": ai_species,
                    "display_name": info.get("display_name", ai_species),
                    "local_name": info.get("local_name", "N/A"),
                    "scientific_name": info.get("scientific_name", "N/A"),
                    "category": info.get("category", "N/A"),
                    "typical_market_price_pkr": info.get("typical_market_price_pkr", 700),
                    "description": info.get("description", ""),
                })
                verification["species_corrected"] = True
            sp["confidence_percent"] = round(ai_species_conf if ai_species != model_species
                                             else max(ai_species_conf, model_species_conf), 2)
            sp["is_uncertain"] = sp["confidence_percent"] < 65.0
        elif ai_species == "other":
            sp["is_uncertain"] = True
            verification["note"] = "This fish does not look like one of the supported species."

        # ---- freshness
        if ai_fresh_conf >= FRESHNESS_OVERRIDE_MIN:
            # Keep the score on the same side as Gemini's verdict.
            fresh_prob = max(ai_score, 0.5) if ai_fresh else min(ai_score, 0.49)
            if ai_fresh != model_fresh:
                verification["freshness_corrected"] = True
            shelf = shelf_life_fn(fresh_prob, sp["predicted_species"])
            fr.update({
                "status": "Fresh" if ai_fresh else "Spoiled",
                "is_fresh": ai_fresh,
                "confidence_percent": round(ai_fresh_conf, 2),
                "freshness_probability": round(fresh_prob, 4),
                "quality_grade": shelf["status_category"],
            })
            result["shelf_life_estimation"].update({
                "storage_refrigerated_hours": shelf["estimated_refrigerated_hours"],
                "storage_refrigerated_days": shelf["estimated_refrigerated_days"],
                "storage_ambient_hours": shelf["estimated_ambient_hours"],
            })
            for key in ("storage_guidance", "guidance", "recommendation"):
                if key in result["shelf_life_estimation"]:
                    result["shelf_life_estimation"][key] = shelf["storage_guidance"]

        corrected = verification["species_corrected"] or verification["freshness_corrected"]
        verification["agrees_with_model"] = not corrected
        verification["summary"] = (
            "AI verified: matches the on-device model." if not corrected
            else "AI corrected the on-device model's prediction."
        )
        result["ai_verification"] = verification
        return result

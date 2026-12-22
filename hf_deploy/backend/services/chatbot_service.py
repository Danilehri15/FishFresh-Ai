"""FishBot, the chat in the app.

1. An AI service, when CHAT_API_KEY is set on the server. The start of the key
   tells which service it belongs to, so a free key from Groq, Google Gemini,
   OpenRouter or Pollinations works without any other setting.
2. Without a key: our own answers (fish_answers.py) for the common questions,
   and Pollinations' open service for the rest. That one gives only 1 answer
   every 45 seconds to everybody on the same network.
3. When no AI answers: our own answers again. FishBot never shows an error.
"""
import json
import os
import re
import ssl
import time
import urllib.request
from typing import Any, Dict, Iterator, List, Optional, Tuple

import certifi

from backend.services.ai_engine import SPECIES_METADATA_MAP
from backend.services.fish_answers import NO_ANSWER, own_answer, prices_in_words

# start of the key -> (address, models: the next one is used when one is busy)
AI_SERVICES = [
    ("gsk_", "https://api.groq.com/openai/v1/chat/completions",
     ["openai/gpt-oss-120b", "openai/gpt-oss-20b", "qwen/qwen3.8-27b"]),
    ("sk-or-", "https://openrouter.ai/api/v1/chat/completions",
     ["google/gemma-4-31b-it:free", "openrouter/free"]),
    ("AIza", "https://generativelanguage.googleapis.com/v1beta/openai/chat/completions",
     ["gemini-flash-latest", "gemini-flash-lite-latest"]),
    ("AQ.", "https://generativelanguage.googleapis.com/v1beta/openai/chat/completions",
     ["gemini-flash-latest", "gemini-flash-lite-latest"]),
    ("sk_", "https://gen.pollinations.ai/v1/chat/completions", ["openai"]),
    ("pk_", "https://gen.pollinations.ai/v1/chat/completions", ["openai"]),
]
OPEN_SERVICE = ("https://text.pollinations.ai/openai", ["openai-fast"])

MAX_WAIT_SECONDS = 32  # the app stops waiting after 40
MAX_QUESTION = 1000    # characters
MAX_HISTORY = 6        # earlier messages sent along, so "it" has a meaning

INSTRUCTION = """You are FishBot, the assistant in Fish Fresh, an app from Pakistan that checks fish with a photo.
Answer questions about fish: cooking, storing, freshness, buying, prices, health and fishing rules. Other simple questions get a short answer too.

Rules:
- Simple words and short answers, at most 120 words.
- Answer in the language of the question: English, Urdu or Roman Urdu.
- Use "- " for lists and **bold** for important words. No headings, tables or links.
- Be safe: raw fish 1-2 days in a home fridge, at most 2 hours outside (1 hour in hot weather). Fish that smells sour or like ammonia must not be eaten, cooking does not make it safe.
- Fresh fish: clear eyes that stand out, red gills, firm meat, shiny skin, mild sea smell. Bad fish: cloudy sunken eyes, brown or grey gills, soft meat, sour smell.
- Fishing ban: sea in Sindh 1 June to 31 July, rivers in Punjab 1 June to 31 August (rod and long line allowed). The dates can change.
- For the price of these fish use only the numbers below. For any other fish say that the app has no price for it.
- If you are not sure, say so.

"""


class ChatbotService:
    def __init__(self):
        self.ssl_context = ssl.create_default_context(cafile=certifi.where())
        self.key = os.getenv("CHAT_API_KEY", "").strip()
        self.service = next(((url, models) for start, url, models in AI_SERVICES if self.key.startswith(start)), None)
        if self.key and not self.service:
            print("[FishBot] CHAT_API_KEY is set, but it is not a Groq, Gemini, OpenRouter or Pollinations key.")

    def handle_query(self, query: str, current_species: Optional[str] = None,
                     history: Optional[List[Dict[str, Any]]] = None) -> Dict[str, Any]:
        query = query.strip()[:MAX_QUESTION]
        ready = own_answer(query, current_species)
        if self.service or ready is None:
            reply = self._ask_ai(query, ready, current_species, history or [])
            if reply:
                return {"reply": reply, "category": "ai_response"}
        return {"reply": ready or NO_ANSWER, "category": "ready_answer"}

    def _ask_ai(self, query: str, ready: Optional[str], species: Optional[str],
                history: List[Dict[str, Any]]) -> Optional[str]:
        rules = INSTRUCTION + prices_in_words()
        if ready:
            rules += f"\n\nChecked facts for this question, build the answer on them:\n{ready}"
        if re.search(r"[\u0600-\u06FF]", query):
            rules += "\n\nWrite this answer in Urdu script."
        else:
            rules += "\n\nWrite this answer with English letters only: in English, or in Roman Urdu when the question is in Roman Urdu."
        messages = [{"role": "system", "content": rules}]
        messages += [{"role": m["role"], "content": str(m.get("content", ""))[:MAX_QUESTION]}
                     for m in history[-MAX_HISTORY:] if m.get("role") in ("user", "assistant")]
        if species in SPECIES_METADATA_MAP:
            query = f"(The last fish I scanned: {SPECIES_METADATA_MAP[species]['display_name']})\n{query}"
        messages.append({"role": "user", "content": query})

        end = time.monotonic() + MAX_WAIT_SECONDS
        for url, key, model in self._ways():
            left = end - time.monotonic()
            if left < 3:
                break
            try:
                reply = self._post(url, key, model, messages, timeout=min(left, 20))
                if reply:
                    return reply
            except Exception as e:  # busy, out of free answers, offline: try the next one
                print(f"[FishBot] {model}: {str(e)[:120]}")
        return None

    def _ways(self) -> Iterator[Tuple[str, str, str]]:
        if self.service:
            for model in self.service[1]:
                yield self.service[0], self.key, model
        for model in OPEN_SERVICE[1]:
            yield OPEN_SERVICE[0], "", model

    def _post(self, url: str, key: str, model: str, messages: List[Dict[str, str]], timeout: float) -> str:
        body: Dict[str, Any] = {"model": model, "messages": messages}
        if "pollinations" not in url:
            body["max_tokens"] = 1200
        if "api.groq.com" in url:  # think a little, and only send the answer
            body["reasoning_effort"] = "low" if "gpt-oss" in model else "none"
        headers = {"Content-Type": "application/json", "User-Agent": "chat-client/1.0"}
        if key:
            headers["Authorization"] = f"Bearer {key}"
        req = urllib.request.Request(url, data=json.dumps(body).encode("utf-8"), headers=headers)
        with urllib.request.urlopen(req, context=self.ssl_context, timeout=timeout) as resp:
            data = json.loads(resp.read().decode("utf-8"))
        return self._clean(data["choices"][0]["message"].get("content") or "")

    @staticmethod
    def _clean(text: str) -> str:
        """Only the answer: no thinking, no advert of the open service, no headings."""
        text = re.sub(r"<think>.*?(</think>|$)", "", text, flags=re.S)
        text = re.split(r"\n\s*-{3,}\s*\n(?=.*pollinations)", text, maxsplit=1, flags=re.S | re.I)[0]
        return re.sub(r"^#{1,6}\s*(.+?)\s*$", r"**\1**", text, flags=re.M).strip()

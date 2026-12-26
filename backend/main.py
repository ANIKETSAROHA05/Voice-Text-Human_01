from fastapi import FastAPI, Depends, HTTPException
from pydantic import BaseModel
from datetime import datetime, timezone, timedelta

app = FastAPI()

class LoginIn(BaseModel):
    email: str
    password: str

class CorrectionIn(BaseModel):
    requestId: str
    text: str
    language: str = "en"
    textVersion: int

# In-memory stores (replace with PostgreSQL in production)
USERS = {}
SESSIONS = {}
USAGE = {}  # user_id -> {week_start, words}

def week_start(now=None):
    now = now or datetime.now(timezone.utc)
    # Monday 00:00 UTC
    days = (now.weekday())  # Monday=0
    start = now.replace(hour=0, minute=0, second=0, microsecond=0) - timedelta(days=days)
    return start

@app.post("/login")
def login(body: LoginIn):
    # verify user (fake)
    uid = body.email
    if uid not in USERS:
        USERS[uid] = {"password": body.password}
    if USERS[uid]["password"] != body.password:
        raise HTTPException(status_code=401, detail="invalid credentials")
    token = f"tok-{uid}"
    SESSIONS[token] = uid
    return {"token": token}

def auth(token: str):
    uid = SESSIONS.get(token)
    if not uid:
        raise HTTPException(status_code=401, detail="expired session")
    return uid

@app.post("/correct")
def correct(body: CorrectionIn, authorization: str = ""):
    token = authorization.replace("Bearer ", "")
    uid = auth(token)
    # idempotency: if requestId seen, return cached (not charged again)
    # (simplified: store seen ids)
    if not hasattr(correct, "_seen"):
        correct._seen = set()
    if body.requestId in correct._seen:
        return {"requestId": body.requestId, "textVersion": body.textVersion, "changes": []}
    correct._seen.add(body.requestId)

    # count corrected words = words in text (fake)
    words = len(body.text.split())
    ws = week_start()
    u = USAGE.setdefault(uid, {"week_start": ws, "words": 0})
    if u["week_start"] != ws:
        u["week_start"] = ws
        u["words"] = 0
    if u["words"] + words > 500:
        # refund not needed (rejected before model)
        raise HTTPException(status_code=429, detail="weekly limit reached")
    # reserve atomically
    u["words"] += words
    try:
        # fake model: replace "teh" -> "the"
        corrected = body.text.replace("teh", "the")
        changes = []
        if corrected != body.text:
            idx = body.text.find("teh")
            if idx >= 0:
                changes.append({"start": idx, "length": 3, "original": "teh", "replacement": "the", "type": "spelling"})
        return {"requestId": body.requestId, "textVersion": body.textVersion, "changes": changes}
    except Exception:
        # refund once
        u["words"] = max(0, u["words"] - words)
        raise HTTPException(status_code=500, detail="provider failure")

@app.get("/usage")
def usage(authorization: str = ""):
    token = authorization.replace("Bearer ", "")
    uid = auth(token)
    u = USAGE.get(uid, {"week_start": week_start(), "words": 0})
    return {"wordsUsed": u["words"], "wordsLeft": max(0, 500 - u["words"]), "reset": (u["week_start"] + timedelta(days=7)).isoformat()}

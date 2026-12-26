# Run VTLai on macOS

## Backend (FastAPI + PostgreSQL)

```bash
brew install postgresql@16 python@3.12
brew services start postgresql@16
createdb vtlai
cd backend
python3 -m venv .venv
source .venv/bin/activate
pip install -r requirements.txt
export DATABASE_URL="postgresql+psycopg://localhost/vtlai"
uvicorn main:app --reload --port 8000
```

## App (Swift)

1. Open Xcode -> New macOS App.
2. Add files from `VTLaiPrototype/Sources/`.
3. Set App Sandbox OFF (entitlements provided).
4. Build & run. Grant Accessibility permission.

## Never run on macOS (NOT TESTED)

- docs/prototype-results.md
- docs/api-keys-results.md
- docs/backend-results.md
- docs/realtime-results.md
- docs/security-results.md
- docs/test-results.md

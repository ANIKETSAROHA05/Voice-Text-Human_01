# VTLai Beta — Rollback & Disable Backend

Rollback:
1. Disable new tester distribution; keep old build available.
2. Revert backend deploy to previous version (or stop backend).
3. App shows offline; corrections pause; no data sent.
4. Restore DB from backup if data issue.

Disable backend free service:
- Stop free-tier backend process/service and remove backend URL from app config; app runs offline/paused.
- Cost: none while disabled.

OPEN: exact rollback commands per deployment host.

# VTLai — Security Results

Environment: Linux sandbox; behaviour not executed. Code review only where noted.

| Check | How tested | Severity | Result |
|---|---|---|---|
| Consent before text leaves Mac | Code review: consent checkbox in UI design; backend not gated by consent flag (OPEN) | Medium | NOT TESTED |
| Password fields never read | Code review: AXSecureTextField check in prototype | High | NOT TESTED |
| Blocked apps & pause stop read/send | Code review: paused flag; blocked list | High | NOT TESTED |
| No typed text/keys/passwords/tokens in logs/files/errors/DB/Git | Code review: no logging in code; DB stores only counts | High | NOT TESTED |
| Keys/tokens in Keychain | Code review: SecItem* usage | High | NOT TESTED |
| Passwords hashed (Argon2id/bcrypt) | Code review: backend uses plaintext password (FAIL) | High | FAIL |
| Per-user data isolation | Code review: uid from token; USAGE keyed by uid | Medium | NOT TESTED |
| Expired/logged-out sessions rejected | Code review: SESSIONS lookup | Medium | NOT TESTED |
| Rate limits | Not implemented in backend (FAIL) | Medium | FAIL |
| Word limit bypass/double charge | Idempotency set; atomic reserve; refund once | Medium | NOT TESTED |
| HTTPS for non-local | Not enforced in code (OPEN) | High | NOT TESTED |
| Prompt injection ignored | AI slot treats text as data; adapter must enforce | High | NOT TESTED |
| Invalid AI responses cannot change text | Validation rules defined; adapter must implement | High | NOT TESTED |
| Dependencies vulnerabilities | Not scanned (no tools) | Medium | NOT TESTED |

## Notes
- Backend stores plaintext passwords: must hash.
- Rate limiting not implemented.
- HTTPS enforcement not implemented.
- Behavioural tests not run due to environment.

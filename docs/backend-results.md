# VTLai — Backend Results

Environment: Linux sandbox without root or Python/PostgreSQL; cannot install or run. All entries NOT TESTED. Manual test steps provided.

## Feature / test results

| Test | Result |
|---|---|
| Wrong login | NOT TESTED |
| Expired session | NOT TESTED |
| Exactly 500 words | NOT TESTED |
| 501 words | NOT TESTED |
| Two requests at same time | NOT TESTED |
| Retry (no double charge) | NOT TESTED |
| Model failure (refund) | NOT TESTED |
| Weekly reset | NOT TESTED |
| Server offline | NOT TESTED |

## Manual test steps

1. Provision PostgreSQL and run backend with uvicorn.
2. Create user, login, obtain token stored in Keychain by app.
3. POST correction with fake model; verify word counting and 500 limit.
4. Test concurrency, retry idempotency, refund on failure, reset Monday UTC.
5. Test server offline handling in app.

# VTLai — API Keys Results

Environment: Linux sandbox; macOS build/run not possible here. All entries NOT TESTED. Manual test steps provided.

## Feature results

| Feature | Result |
|---|---|
| Add entry (name, provider, key, model, base URL custom only) | NOT TESTED |
| Edit entry | NOT TESTED |
| Test entry (fixed sample sentence) | NOT TESTED |
| Select entry | NOT TESTED |
| Disable entry | NOT TESTED |
| Delete entry | NOT TESTED |
| Exactly one selected or none | NOT TESTED |
| Keys in Keychain, non-secret settings elsewhere | NOT TESTED |
| Masked display | NOT TESTED |
| HTTPS only, no redirect key forwarding | NOT TESTED |
| Consent before saving + destination disclosure | NOT TESTED |
| Provider adapters follow ai-slot.md | NOT TESTED |
| Re-test after key/model/URL change | NOT TESTED |
| No auto-switch on delete/fail | NOT TESTED |

## Error results

| Error | Result |
|---|---|
| Success (mock) | NOT TESTED |
| Invalid key | NOT TESTED |
| No permission | NOT TESTED |
| Wrong model or URL | NOT TESTED |
| Rate limit | NOT TESTED |
| Timeout | NOT TESTED |
| No internet | NOT TESTED |
| Bad response | NOT TESTED |

## Manual test steps

1. Build on macOS with App Sandbox OFF.
2. Add entries for OpenAI, Anthropic, Gemini, custom OpenAI-compatible.
3. Verify keys stored in Keychain (not files/logs).
4. Test each with fixed sample sentence via mock server scenarios.
5. Edit/select/disable/delete; verify no auto-switch on failure.
6. Confirm HTTPS-only and redirect handling.
7. Confirm consent + destination disclosure shown.

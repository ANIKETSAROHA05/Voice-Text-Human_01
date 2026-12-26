# VTLai — Realtime Results

Environment: Linux sandbox; macOS build/run not possible here. All entries NOT TESTED. Manual test steps provided.

## Test results

| Test | Result |
|---|---|
| Fast typing | NOT TESTED |
| Slow response | NOT TESTED |
| App switching | NOT TESTED |
| Undo | NOT TESTED |
| Emoji | NOT TESTED |
| Long text | NOT TESTED |
| Offline | NOT TESTED |
| Invalid key | NOT TESTED |
| Limit reached | NOT TESTED |
| Pause | NOT TESTED |
| Blocked app | NOT TESTED |
| TextEdit | NOT TESTED |
| Notes | NOT TESTED |
| WhatsApp | NOT TESTED |

## Manual test steps

1. Build macOS app with real-time correction enabled (600 ms pause, configurable).
2. Type in TextEdit, Notes, WhatsApp; verify corrections apply after pause.
3. Test fast typing, app switching, undo, emoji, long text.
4. Test offline, invalid key, limit reached, pause, blocked app states.
5. Verify no own-replacement or undone correction re-corrected.

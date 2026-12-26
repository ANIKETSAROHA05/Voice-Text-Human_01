# VTLai — Prototype Results

Environment: Linux sandbox; macOS build/run not possible here. All entries NOT TESTED. Manual test steps provided.

## Results table

| App | Read | Replace | Cursor | Undo | Formatting preserved | Password field skipped |
|---|---|---|---|---|---|---|
| TextEdit | NOT TESTED | NOT TESTED | NOT TESTED | NOT TESTED | NOT TESTED | NOT TESTED |
| Notes | NOT TESTED | NOT TESTED | NOT TESTED | NOT TESTED | NOT TESTED | NOT TESTED |
| WhatsApp | NOT TESTED | NOT TESTED | NOT TESTED | NOT TESTED | NOT TESTED | NOT TESTED |

(Social media target chosen: WhatsApp, per user answer.)

## Manual test steps

1. Build the Swift prototype in Xcode on macOS with App Sandbox OFF (entitlements provided).
2. Grant Accessibility permission when prompted.
3. Open TextEdit, type "teh " and pause. Verify "teh" becomes "the" and cursor lands after "the".
4. Press Cmd+Z to undo; verify "the" reverts to "teh" and is not immediately corrected again.
5. Repeat in Notes.
6. Repeat in WhatsApp.
7. Type "teh😀" (emoji) and verify cursor/offsets remain correct (UTF-16).
8. Open a password field (e.g., System Settings login) and verify no read/replacement occurs.
9. Toggle Pause from menu bar; verify no corrections while paused.
10. Verify no network calls and no typed text logged.

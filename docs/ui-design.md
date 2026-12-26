# VTLai — UI Design

## Screens

1. First-time setup / consent
2. Accessibility permission request
3. Login
4. Menu bar menu
5. Settings (main)
6. API keys list
7. Add / edit API key
8. Test API key result
9. Blocked apps
10. Weekly usage
11. Privacy / where text is sent
12. Small floating status dot (overlay, not a window)

## 1. First-time setup / consent

```
+----------------------------------+
|  Welcome to VTLai                |
|                                  |
|  VTLai corrects your English     |
|  spelling, punctuation and       |
|  grammar as you type in other    |
|  apps.                           |
|                                  |
|  Your typed text is sent to the  |
|  selected AI provider for        |
|  correction. See Privacy for     |
|  details.                        |
|                                  |
|  [ ] I agree to send text for    |
|      correction                  |
|                                  |
|  [Continue]                      |
+----------------------------------+
```

Buttons:
- Checkbox: must be checked to enable Continue.
- Continue: proceeds to Accessibility permission request.

## 2. Accessibility permission request

```
+----------------------------------+
|  Accessibility permission needed |
|                                  |
|  VTLai needs Accessibility       |
|  access to read and correct      |
|  text in other apps.             |
|                                  |
|  [Open System Settings]          |
|  [I've granted it, check]        |
|  [Quit]                          |
+----------------------------------+
```

Buttons:
- Open System Settings: opens macOS Accessibility settings.
- I've granted it, check: re-checks permission; proceeds to Login if granted.
- Quit: exits app.

State if not granted: same screen, button re-checks.

## 3. Login

```
+----------------------------------+
|  Log in to VTLai                 |
|                                  |
|  Email:    [____________]        |
|  Password: [____________]        |
|                                  |
|  [Log in]   [Create account]     |
|                                  |
|  Error: (message)                |
+----------------------------------+
```

Buttons:
- Log in: submits credentials.
- Create account: opens account creation (email + password).

## 4. Menu bar menu

```
VTLai
------------------
Status: Active
[Pause] / [Resume]
------------------
Settings...
Weekly usage
Blocked apps
Privacy
------------------
Log out
Quit
```

Items:
- Status line: "Active", "Paused", or "Checking...".
- Pause/Resume: toggles pause.
- Settings...: opens Settings window.
- Weekly usage: opens Weekly usage screen.
- Blocked apps: opens Blocked apps screen.
- Privacy: opens Privacy screen.
- Log out: logs out, returns to Login.
- Quit: exits app.

## 5. Settings (main)

```
+----------------------------------+
|  Settings                        |
|                                  |
|  General                         |
|  [ ] Launch at login             |
|                                  |
|  API keys                        |
|  [Manage API keys...]            |
|                                  |
|  Selected key: (name or "Free")  |
|                                  |
|  Blocked apps                    |
|  [Manage blocked apps...]        |
+----------------------------------+
```

Buttons:
- Manage API keys...: opens API keys list.
- Manage blocked apps...: opens Blocked apps screen.

## 6. API keys list

```
+----------------------------------+
|  API keys                        |
|                                  |
|  ( ) Free (built-in)             |
|  (o) My OpenAI key  [Edit][Test] |
|      sk-...****                  |
|  ( ) Work key       [Edit][Test] |
|      sk-...****                  |
|                                  |
|  [+ Add key]  [Delete selected]  |
|                                  |
|  [Back]                          |
+----------------------------------+
```

Rules:
- Only radio selection; selecting changes active key.
- Full key never shown; only masked preview (last 4 chars hidden? show first 3 + ****).
- Never switch provider without user permission (selection is explicit).

Buttons:
- Radio: select active key.
- Edit: opens Add/edit with that key loaded.
- Test: runs test, shows result.
- + Add key: opens Add/edit empty.
- Delete selected: deletes selected key after confirm.
- Back: returns to Settings.

## 7. Add / edit API key

```
+----------------------------------+
|  Add API key                     |
|                                  |
|  Name:     [____________]        |
|  Provider: [dropdown]            |
|  Key:      [____________]        |
|                                  |
|  [Save]  [Cancel]                |
|  Test result: (none/ok/error)    |
|  [Test key]                      |
+----------------------------------+
```

Buttons:
- Save: saves key (masked in list).
- Cancel: discards changes.
- Test key: validates key, shows result inline.

## 8. Test API key result

Shown inline in Add/edit:

```
Test result: OK — provider responded.
```
or
```
Test result: Error — invalid key / provider error.
```

## 9. Blocked apps

```
+----------------------------------+
|  Blocked apps                    |
|                                  |
|  WhatsApp                        |
|  Notes                           |
|  [ ] Safari                      |
|  [ ] Chrome                      |
|                                  |
|  [+ Add app]  [Remove]           |
|  [Back]                          |
+----------------------------------+
```

Buttons:
- Checkbox per app: toggles blocked.
- + Add app: pick from running/installed apps.
- Remove: removes selected.
- Back: returns to Settings.

## 10. Weekly usage

```
+----------------------------------+
|  Weekly usage                    |
|                                  |
|  Plan: Free                      |
|  Words corrected: 120 / 500      |
|  Words left: 380                 |
|  Resets: Monday 00:00 UTC        |
|                                  |
|  Using your own key: no limit.   |
|                                  |
|  [Back]                          |
+----------------------------------+
```

Notes:
- With own key selected: show "No weekly limit (using your own key)".
- Count = corrected words. Reset Monday 00:00 UTC.

## 11. Privacy

```
+----------------------------------+
|  Privacy                         |
|                                  |
|  Where your text is sent:        |
|  - Selected AI provider endpoint |
|    (shown here: provider name)   |
|                                  |
|  VTLai never reads password      |
|  fields, never logs typed text    |
|  or API keys.                    |
|                                  |
|  [Back]                          |
+----------------------------------+
```

## 12. Small floating status dot (overlay)

- Small circular dot, ~8px, non-interactive, top-right area of screen or near text cursor (TBD).
- Does not take keyboard focus.
- Must not resemble macOS camera/mic indicator (avoid solid orange/green camera dot style; use neutral gray/blue with distinct shape/label on hover).
- Show state by shape/icon AND color (not color alone):
  - Active: filled circle + subtle pulse.
  - Checking: spinning ring / half-filled.
  - Paused: two vertical bars (pause icon).
- Hover tooltip shows text status ("VTLai: Active").

## State screens

### Active / checking / paused
- Dot reflects state (see above).
- Menu bar status line reflects state.

### No Accessibility permission
- Show screen 2; app paused until granted.

### Not logged in
- Show screen 3; no correction performed.

### No internet
- Dot shows paused-like state with "Offline" tooltip.
- Menu bar status: "Offline".
- Corrections paused; no data sent.

### Invalid API key / provider error
- Inline error in Add/edit test result.
- Menu bar notification (non-modal) once: "API key error — check settings."

### Weekly limit reached (free tier)
- Correction paused for free tier.
- Small non-modal banner: "Weekly limit reached. Add your own key or wait for reset."
- Menu bar status: "Limit reached".

### Unsupported app or password field
- No correction; dot shows neutral "inactive" (hollow circle).
- No modal interruption.

## Flow between screens

Start app
  -> First-time consent (if not accepted)
    -> Accessibility permission (if not granted)
      -> Login (if not logged in)
        -> Background running + dot visible

Menu bar
  -> Settings -> API keys -> Add/Edit -> Test -> Save/Cancel
  -> Blocked apps
  -> Weekly usage
  -> Privacy
  -> Pause/Resume
  -> Log out -> Login

Errors:
- Login fail -> stay on Login, show error.
- No internet -> pause corrections, show offline state; retry automatically.
- Invalid key -> test result error; optional banner.
- Limit reached -> pause free-tier corrections; banner + menu status.
- No Accessibility -> permission screen; block corrections.
- Password field / unsupported app -> silent skip, dot inactive.

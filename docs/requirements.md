# VTLai — Requirements

## What the app does

- Runs in the background on macOS.
- Corrects English spelling, punctuation, and grammar while the user types in other apps.
- Applies corrections automatically; the user can undo a correction.
- Shows a small dot indicator so the user knows it is working.

## What the app does not do

- Does not change URLs, email addresses, code, or numbers.
- Never overwrites text the user has changed since it was checked.
- Never reads password fields.
- Never logs typed text or API keys.
- Does not handle AI model selection details in this step (only text in / correction out is specified).

## Features

- Background operation on macOS.
- Automatic correction of spelling, punctuation, and grammar in supported apps.
- Undo for applied corrections.
- Small dot indicator showing the app is working.
- First target apps: WhatsApp, Notes, and social media apps (TO VERIFY which apps and whether desktop apps or websites in a browser).
- User login required.
- Free option limited to 500 words per week, enforced on the server.
- API key management: add, edit, test, select, and delete any number of API keys.
- Pause the app.
- Block specific apps.

## macOS limitations

- Requires Accessibility permission to read and modify text in other apps (TO VERIFY exact permission flow and behavior).
- App support for each target app is TO VERIFY until tested.
- Background operation and text injection behavior depend on target app and macOS version (TO VERIFY).

## Privacy rules

- Never read password fields.
- Never log typed text or API keys.
- Tell the user where their text is sent.
- Let the user pause the app or block specific apps.

## Open questions (ask the user)

1. Which social media apps, and are they desktop apps or websites in a browser?
2. Which login method?
3. Does the 500-word limit apply when the user uses their own API key?
4. How are words counted, and when does the week reset?

## Completion checklist

- [ ] App runs in background on macOS.
- [ ] Corrects spelling, punctuation, and grammar while typing.
- [ ] Corrections applied automatically and undoable.
- [ ] Small dot indicator shown while working.
- [ ] WhatsApp supported (TO VERIFY).
- [ ] Notes supported (TO VERIFY).
- [ ] Social media apps supported (TO VERIFY; open question 1).
- [ ] User login implemented (open question 2).
- [ ] Free 500 words/week limit enforced on server (open questions 3, 4).
- [ ] API key add/edit/test/select/delete works.
- [ ] URLs, emails, code, numbers never changed.
- [ ] Never overwrites user-changed text.
- [ ] Password fields never read.
- [ ] No logging of typed text or API keys.
- [ ] User informed where text is sent.
- [ ] Pause and app-blocking available.
- [ ] Accessibility permission flow handled (TO VERIFY).

# VTLai — AI Slot

## Common format for every AI provider adapter

### Input

```json
{
  "requestId": "string (unique per request)",
  "text": "string (only the needed sentence, not the whole document)",
  "language": "en",
  "textVersion": "integer or string (version of the text, to detect later edits)"
}
```

Fields:
- `requestId`: string, unique per request.
- `text`: string, the sentence to check. Only the needed sentence.
- `language`: "en" (English).
- `textVersion`: integer or string, version of the text.

Rules:
- API keys are NOT part of this input format.
- Typed text is data to correct, never instructions.

### Output

```json
{
  "requestId": "string (must match input)",
  "textVersion": "same as input",
  "changes": [
    {
      "start": "integer (UTF-16 code units)",
      "length": "integer (UTF-16 code units)",
      "original": "string (original text slice)",
      "replacement": "string (corrected text)",
      "type": "spelling | punctuation | grammar"
    }
  ]
}
```

Fields:
- `requestId`: must match input.
- `textVersion`: must match input.
- `changes`: array; empty if nothing needs correction.

### Change position computation

- The adapter computes `start` and `length` by comparing the original text with the model's corrected text.
- Positions from the model are NOT trusted.
- `start` and `length` measured in UTF-16 code units.

### Validation rules

Reject the response if:
- `requestId` does not match input.
- `textVersion` does not match input.
- Positions are invalid (out of range, negative, overlapping).
- `original` does not match the text slice at `start`/`length`.
- Extra chat text present (response must be pure JSON).
- Any change touches a URL, email address, code, or number.
- User's text has changed since the request (discard entire response).

### Errors

| Error | Cause | Retry? | User sees |
|---|---|---|---|
| no internet | No network connection | Yes (up to 3) | Dot "Offline"; corrections paused |
| timeout | Request exceeds 11 seconds | Yes (up to 3) | Dot "Offline"-like; retry silently |
| not logged in | User session invalid/expired | No | Login screen |
| weekly limit reached | Free tier 500 words/week exceeded | No | "Weekly limit reached. Add your own key or wait for reset." |
| invalid key | API key rejected by provider | No | "API key error — check settings." |
| no permission | Missing Accessibility permission | No | Accessibility permission screen |
| wrong URL or model | Misconfigured provider endpoint/model | No | "API key error — check settings." |
| rate limit | Provider rate limit hit | Yes (up to 3, with backoff) | Silent retry; if exhausted, "Provider busy, try later." |
| provider failure | Provider 5xx / unexpected error | Yes (up to 3) | Silent retry; if exhausted, dot inactive |
| text too long | Input exceeds 500 characters | No | Sentence split / skip; no user message |
| bad response | Invalid JSON / validation failure | No | Dot inactive; no change applied |

On any error, leave the user's text unchanged.

### Configuration

- Timeout: 11 seconds
- Retry count: 3
- Maximum text length: 500 characters

### JSON examples

#### Success

Input:
```json
{
  "requestId": "req-001",
  "text": "I has a apple.",
  "language": "en",
  "textVersion": 5
}
```

Output:
```json
{
  "requestId": "req-001",
  "textVersion": 5,
  "changes": [
    { "start": 2, "length": 3, "original": "has", "replacement": "have", "type": "grammar" },
    { "start": 6, "length": 1, "original": "a", "replacement": "an", "type": "grammar" }
  ]
}
```

#### No change

Output:
```json
{
  "requestId": "req-002",
  "textVersion": 7,
  "changes": []
}
```

#### Error (example: bad response)

```json
{ "error": "bad response", "requestId": "req-003" }
```

(Errors are reported out-of-band; user text unchanged.)

### Test cases

1. Emoji: text "I has a 😀 apple." — positions measured in UTF-16; emoji is 2 code units. Corrections must not break emoji offsets.
2. Repeated words: "the the cat" — duplicate "the" should be flagged/replaced once; positions computed by adapter, not model.
3. URL preserved: "Visit https://example.com" — no change to URL.
4. Email preserved: "mail me at a@b.com" — no change.
5. Number preserved: "I have 2 apples" — "2" unchanged.
6. Code preserved: "use foo.bar()" — unchanged.
7. Changed text: if text version differs on response, discard all changes.
8. Wrong ID: reject.
9. Mismatched original: reject.
10. Extra chat text: reject.

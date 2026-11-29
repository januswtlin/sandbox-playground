# Design: 0001-hello

## Requirement
"A file hello.txt that greets the reader." (see `requirement.md`)

## Decision
- **Language: English.** This is the director's decision, relayed by the lead.

## Design
- Add one plain-text file, `hello.txt`.
- **Location (approved by the director in the story, PR #8):** the repository root.
- Encoding is UTF-8, with a single line ending in a newline.
- **Wording (approved by the director in the story, PR #8):**

  ```
  Hello, reader!
  ```

## Verification
- `hello.txt` exists at the approved location (the repository root).
- It contains an English greeting addressed to the reader, matching the approved wording (above).

## Out of scope
Code, build steps, and translations.

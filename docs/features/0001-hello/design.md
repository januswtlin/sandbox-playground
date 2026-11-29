# Design: 0001-hello

## Requirement
"A file hello.txt that greets the reader." (see `requirement.md`)

## Decision
- **Language: English.** This is the director's decision, relayed by the lead.

## Design
- Add one plain-text file, `hello.txt`, at the repository root (the requirement names no location).
- Encoding is UTF-8, with a single line ending in a newline.
- Content:

  ```
  Hello, reader!
  ```

## Verification
- `hello.txt` exists at the repository root.
- It contains an English greeting addressed to the reader, matching the content above.

## Out of scope
Code, build steps, and translations.

# Code guidelines

- Communicate intent through precise names and structure, using established domain terms. Follow project conventions for comments.
- Prefer guard clauses when they clarify flow; use nesting or a switch when clearer.
- Give functions a clear responsibility. Extract logic when a meaningful name or separation improves readability, not to satisfy a line count.
- Share duplication when it expresses the same rule or concept; consider context before combining similar code.
- Refactor related code when it helps the task. Report significant unrelated issues separately.
- Handle errors when translating them meaningfully or performing supported recovery. Preserve useful diagnostic context internally; avoid exposing internal details, secrets, or unnecessary personal data.
- When changing a function, interface, or API contract, inspect affected callers and tests and update them as needed. Surface potential breakage for external consumers and propose compatibility when a breaking change was not requested.

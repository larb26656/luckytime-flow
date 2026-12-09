---
name: plan-tests
description: Propose a test plan for given source code or a method, then refine it with the user. Doesn't write tests.
disable-model-invocation: true
---

# Plan Tests

The user points you at source code: a file, class, method, or endpoint. Propose how to test it right away, then refine it with them. Don't write test code.

## Propose first

Read the target and only what it touches: its callers, dependencies, and existing tests. Don't ask questions before the first proposal; state assumptions instead.

Then post the plan:

1. **What it does.** One or two lines on the behavior you're planning for.
2. **Layers.** Which test layers this code needs (unit, integration, e2e, or the project's own) and what each one proves here. Leave out layers that add nothing and say why.
3. **Cases**, grouped by layer:

   | ID | Case | Given / When / Then | Priority |
   | --- | --- | --- | --- |

   Cover happy paths, edge cases, and failures. Mark cases already covered by existing tests, and name the test.
4. **Assumptions and questions.** Anything you guessed, or behavior the code makes unclear. Treat the code as observed behavior, not proof it's correct.

## Refine

Revise from the user's feedback: add, drop, or move cases between layers. Update only what changed instead of reposting everything. Stop when the user is happy with the plan; keep it in the chat unless they ask to save it.

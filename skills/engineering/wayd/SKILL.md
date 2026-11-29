---
name: wayd
description: Report what the agent is doing or has done, including outcomes, decisions, verification, blockers, and next steps, like an engineer reporting to a manager.
---

# What Are You Doing?

Pause implementation and report the current work without modifying anything.

Use conversation history and inspect relevant current changes, commits, or available test evidence as needed. Do not attribute unrelated existing changes to yourself. Distinguish completed work from planned work, and observed facts from assumptions. Do not run new tests merely to produce a status report.

Report concisely in the user's language:

- **Objective:** original task and intended outcome.
- **Progress:** completed outcomes and current activity, rather than a file-by-file diff.
- **Decisions:** significant choices, rationale, and deviations from requirements, especially choices made without user guidance.
- **Verification:** actual test/check results, including failures and checks not run. Never imply success without evidence.
- **Remaining:** unfinished work, risks, blockers, and next steps.
- **Needs your attention:** decisions or review needed from the user; say none if appropriate.

If evidence is unavailable, say so. Do not continue implementation, edit files, commit, or push as part of this skill.

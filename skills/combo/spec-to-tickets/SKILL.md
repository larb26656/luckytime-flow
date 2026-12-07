---
name: spec-to-tickets
description: Chain Matt Pocock's to-spec and to-tickets skills to create a spec and turn it into tickets. Use when the user invokes spec-to-tickets or explicitly asks to run both skills in sequence.
disable-model-invocation: true
---

# Spec to Tickets

## Preflight

Before doing any task work, verify that both `to-spec` and `to-tickets` from [Matt Pocock's skills](https://github.com/mattpocock/skills) are available by running the bundled check script:

```bash
bash check-skills.sh to-spec to-tickets
```

The check script searches for skills in this order:
1. Project scope via `npx skills list --json` (checks installed project skills)
2. Global scope via `npx skills list --json -g` (for skills not found in project)
3. Fallback to directory checking when CLI unavailable (project directories first, then global)

If the check exits non-zero, report the missing skills and link to https://github.com/mattpocock/skills. Stop without starting the chain. Do not install skills, substitute another workflow, or claim a dependency was invoked when it was not.

## Workflow

1. Read the installed `to-spec` skill and follow it for the user's request, including its prerequisites, required decisions, and configured destination. Take the `path` of the entry whose `name` is `to-spec` from `npx skills list --json` (project scope first; if it is absent there, from `npx skills list --json -g`) and read `<path>/SKILL.md`. If the CLI returned no path, read the `SKILL.md` in the directory the preflight reported. Do not invoke `to-spec` through the Skill tool.
2. Once the spec is complete, pass its content or reference and relevant decisions to `to-tickets`. Read that skill the same way (the `path` of the entry whose `name` is `to-tickets`) and follow `<path>/SKILL.md`, including its tracker setup and required decisions. Do not invoke `to-tickets` through the Skill tool.
3. Report the spec and ticket references or locations and their actual status. If a step is blocked, fails, or requires a user decision, stop and report the actual state; do not claim later steps succeeded.

Follow the installed skills' current instructions rather than copying or overriding them. Honor any required setup, user decisions, and higher-priority instructions. Do not proceed to the next step while a prerequisite remains unresolved.

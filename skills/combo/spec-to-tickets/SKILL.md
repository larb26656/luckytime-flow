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
1. Project scope via `skills list --json` when the `skills` command is already installed, otherwise `npx --no-yes skills list --json`. `--no-yes` is npm's negation of `--yes`: it cancels instead of installing the CLI or prompting. Do not run `npx skills list` without `--no-yes`.
2. Global scope the same way, with `-g`, for skills not found in the project.
3. Fallback to directory checking when the CLI is unavailable or refuses to run (project directories first, then global).

If the check exits non-zero, stop before any task work. Tell the user which skills are missing and that they need to install those skills themselves. You may show the install command the check printed, for example `npx skills add https://github.com/mattpocock/skills --skill to-spec`. Do not run it, do not offer to run it, and do not install anything. Do not substitute another workflow or claim a dependency was invoked when it was not.

## Workflow

1. Read the installed `to-spec` skill and follow it for the user's request, including its prerequisites, required decisions, and configured destination. Take the `path` of the entry whose `name` is `to-spec` from `skills list --json`, or from `npx --no-yes skills list --json` when `skills` is not already installed (project scope first; if it is absent there, add `-g`). Do not run `npx skills list` without `--no-yes`, and do not run `npx skills add`. Read `<path>/SKILL.md`. If the CLI returned no path, read the `SKILL.md` in the directory the preflight reported. Do not invoke `to-spec` through the Skill tool.
2. Once the spec is complete, pass its content or reference and relevant decisions to `to-tickets`. Read that skill the same way (the `path` of the entry whose `name` is `to-tickets`) and follow `<path>/SKILL.md`, including its tracker setup and required decisions. Do not invoke `to-tickets` through the Skill tool.
3. Report the spec and ticket references or locations and their actual status. If a step is blocked, fails, or requires a user decision, stop and report the actual state; do not claim later steps succeeded.

Follow the installed skills' current instructions rather than copying or overriding them. Honor any required setup, user decisions, and higher-priority instructions. Do not proceed to the next step while a prerequisite remains unresolved.

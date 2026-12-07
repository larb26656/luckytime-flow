---
name: spec-to-tickets
description: Chain Matt Pocock's to-spec and to-tickets skills to create a spec and turn it into tickets. Use when the user invokes spec-to-tickets or explicitly asks to run both skills in sequence.
---

# Spec to Tickets

## Preflight

Before doing any task work, verify that both `to-spec` and `to-tickets` from [Matt Pocock's skills](https://github.com/mattpocock/skills) are available:

1. Run `npx skills list --json` to check for installed skills. Parse the JSON output to locate skills named `to-spec` and `to-tickets`.
2. If the CLI is unavailable or fails, fall back to checking the agent's skill directories for `SKILL.md` files with `name: to-spec` and `name: to-tickets` in their YAML frontmatter.
3. For each found skill, verify its instructions can be read and that it matches the expected Matt Pocock skill (by checking the skill content or structure, not by author metadata which may include credits to other contributors).

If either skill is missing, inaccessible, or cannot be verified, report every unresolved dependency and link to the upstream repository. Stop without starting the chain. Do not install skills, substitute another workflow, or claim a dependency was invoked when it was not.

## Workflow

1. Invoke or read and follow `to-spec` for the user's request, including its prerequisites, required decisions, and configured destination.
2. Once the spec is complete, pass its content or reference and relevant decisions to `to-tickets`. Invoke or read and follow that skill, including its tracker setup and required decisions.
3. Report the spec and ticket references or locations and their actual status. If a step is blocked, fails, or requires a user decision, stop and report the actual state; do not claim later steps succeeded.

Follow the installed skills' current instructions rather than copying or overriding them. Honor any required setup, user decisions, and higher-priority instructions. Do not proceed to the next step while a prerequisite remains unresolved.

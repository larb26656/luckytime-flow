---
name: spec-to-tickets
description: Chain Matt Pocock's to-spec and to-tickets skills to create a spec and turn it into tickets. Use when the user invokes spec-to-tickets or explicitly asks to run both skills in sequence.
---

# Spec to Tickets

## Preflight

Before doing any task work, locate both `to-spec` and `to-tickets` from [Matt Pocock's skills](https://github.com/mattpocock/skills) using the current agent's skill discovery mechanism. Verify that each is available and its instructions can be read or invoked. Resolve name collisions to the intended Matt Pocock skills; do not assume a same-named skill is the right one.

If either skill is missing, inaccessible, or cannot be identified, report every unresolved dependency and link to the upstream repository. Stop without starting the chain. Do not install skills, substitute another workflow, or claim a dependency was invoked when it was not.

## Workflow

1. Invoke or read and follow `to-spec` for the user's request, including its prerequisites, required decisions, and configured destination.
2. Once the spec is complete, pass its content or reference and relevant decisions to `to-tickets`. Invoke or read and follow that skill, including its tracker setup and required decisions.
3. Report the spec and ticket references or locations and their actual status. If a step is blocked, fails, or requires a user decision, stop and report the actual state; do not claim later steps succeeded.

Follow the installed skills' current instructions rather than copying or overriding them. Honor any required setup, user decisions, and higher-priority instructions. Do not proceed to the next step while a prerequisite remains unresolved.

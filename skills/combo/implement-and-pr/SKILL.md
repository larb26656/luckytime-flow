---
name: implement-and-pr
description: Chain Matt Pocock's implement and pr skills to implement a requested task and create a pull request. Use when the user invokes implement-and-pr or explicitly asks to implement work and follow it with a PR using these skills.
---

# Implement and PR

## Preflight

Before doing any task work, locate both `implement` and `pr` from [Matt Pocock's skills](https://github.com/mattpocock/skills) using the current agent's skill discovery mechanism. Verify that each is available and its instructions can be read or invoked. Resolve name collisions to the intended Matt Pocock skills; do not assume a same-named skill is the right one.

If either skill is missing, inaccessible, or cannot be identified, report every unresolved dependency and link to the upstream repository. Stop without starting the chain. Do not install skills, substitute another workflow, or claim a dependency was invoked when it was not.

## Workflow

1. Invoke or read and follow `implement` for the user's task, including its prerequisites, decisions, reviews, and checks. Preserve its output and evidence for the next step.
2. Once implementation completes successfully, invoke or read and follow `pr` using the completed work and verification evidence. If its instructions only prepare the PR content, use the project's normal Git hosting workflow to create the PR. Respect applicable permissions and user decisions.
3. Report the implementation and verification outcome and the PR link. If a step is blocked, fails, or requires a user decision, stop and report the actual state; do not claim later steps succeeded.

Follow the installed skills' current instructions rather than copying or overriding them. Honor any required setup, user decisions, and higher-priority instructions. Do not proceed to the next step while a prerequisite remains unresolved.

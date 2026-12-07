---
name: implement-and-pr
description: Chain Matt Pocock's implement and pr skills to implement a requested task and create a pull request. Use when the user invokes implement-and-pr or explicitly asks to implement work and follow it with a PR using these skills.
---

# Implement and PR

## Preflight

Before doing any task work, verify that both `implement` and `pr` from [Matt Pocock's skills](https://github.com/mattpocock/skills) are available:

1. Run `npx skills list --json` to check for installed skills. Parse the JSON output to locate skills named `implement` and `pr`.
2. If the CLI is unavailable or fails, fall back to checking the agent's skill directories for `SKILL.md` files with `name: implement` and `name: pr` in their YAML frontmatter.
3. For each found skill, verify its instructions can be read and that it matches the expected Matt Pocock skill (by checking the skill content or structure, not by author metadata which may include credits to other contributors).

If either skill is missing, inaccessible, or cannot be verified, report every unresolved dependency and link to the upstream repository. Stop without starting the chain. Do not install skills, substitute another workflow, or claim a dependency was invoked when it was not.

## Workflow

1. Invoke or read and follow `implement` for the user's task, including its prerequisites, decisions, reviews, and checks. Preserve its output and evidence for the next step.
2. Once implementation completes successfully, invoke or read and follow `pr` to prepare the PR body using the completed work and verification evidence. The `pr` skill provides a template for the PR body content but does not create the PR itself.
3. After preparing the PR body with `pr`, create the actual pull request using the project's normal Git hosting workflow (ManagePullRequest tool, `gh pr create`, or equivalent). Use the prepared content as the PR body. Respect applicable permissions and user decisions.
4. Report the implementation and verification outcome and the PR link. If a step is blocked, fails, or requires a user decision, stop and report the actual state; do not claim later steps succeeded.

Follow the installed skills' current instructions rather than copying or overriding them. Honor any required setup, user decisions, and higher-priority instructions. Do not proceed to the next step while a prerequisite remains unresolved.

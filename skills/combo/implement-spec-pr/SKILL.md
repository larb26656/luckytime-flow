---
name: implement-spec-pr
description: Chain Matt Pocock's implement-spec and pr skills to implement a spec with tickets and create a pull request. Use when the user invokes implement-spec-pr or explicitly asks to implement a spec with tickets and follow it with a PR using these skills.
---

# Implement Spec and PR

## Preflight

Before doing any task work, verify that both `implement-spec` and `pr` from [Matt Pocock's skills](https://github.com/mattpocock/skills) are available, and that the issue tracker is configured:

1. Run `npx skills list --json` to check for installed skills. Parse the JSON output to locate skills named `implement-spec` and `pr`.
2. If the CLI is unavailable or fails, fall back to checking the agent's skill directories for `SKILL.md` files with `name: implement-spec` and `name: pr` in their YAML frontmatter.
3. For each found skill, verify its instructions can be read and that it matches the expected Matt Pocock skill (by checking the skill content or structure, not by author metadata which may include credits to other contributors).
4. Check that the issue tracker is configured by looking for `docs/agents/issue-tracker.md`. If missing, report that the user needs to run `/setup-matt-pocock-skills` first, as `implement-spec` requires an issue tracker to fetch the spec and tickets.

If either skill is missing, inaccessible, or cannot be verified, or if the issue tracker is not configured, report every unresolved dependency and link to the upstream repository or setup instructions. Stop without starting the chain. Do not install skills, substitute another workflow, or claim a dependency was invoked when it was not.

## Workflow

1. Invoke or read and follow `implement-spec` for the user's spec and tickets, including its prerequisites, decisions, subagent delegation, and verification. The skill creates an integration branch, delegates implementation to subagents in worktrees, and merges completed tickets. Preserve its output and evidence for the next step.
2. Once implementation completes successfully on the integration branch, invoke or read and follow `pr` to prepare the PR body using the completed work and verification evidence. The `pr` skill provides a template for the PR body content but does not create the PR itself.
3. After preparing the PR body with `pr`, create the actual pull request using the project's normal Git hosting workflow (ManagePullRequest tool, `gh pr create`, or equivalent). Use the prepared content as the PR body. If `implement-spec` already created a draft PR, update it to ready for review instead of creating a new one. Respect applicable permissions and user decisions.
4. Report the implementation and verification outcome, ticket resolution status, and the PR link. If a step is blocked, fails, or requires a user decision, stop and report the actual state; do not claim later steps succeeded.

Follow the installed skills' current instructions rather than copying or overriding them. Honor any required setup, user decisions, and higher-priority instructions. Do not proceed to the next step while a prerequisite remains unresolved.

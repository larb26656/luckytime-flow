---
name: implement-spec-pr
description: Chain Matt Pocock's implement-spec and pr skills to implement a spec with tickets and create a pull request. Use when the user invokes implement-spec-pr or explicitly asks to implement a spec with tickets and follow it with a PR using these skills.
disable-model-invocation: true
---

# Implement Spec and PR

## Preflight

Before doing any task work, verify that both `implement-spec` and `pr` from [Matt Pocock's skills](https://github.com/mattpocock/skills) are available, and that the issue tracker is configured:

1. Run the bundled check script to verify required skills:
   ```bash
   bash check-skills.sh implement-spec pr
   ```
   The check script searches for skills in this order:
   - Project scope via `npx skills list --json` (checks installed project skills)
   - Global scope via `npx skills list --json -g` (for skills not found in project)
   - Fallback to directory checking when CLI unavailable (project directories first, then global)

2. Check that the issue tracker is configured by looking for `docs/agents/issue-tracker.md`. If missing, report that the user needs to run `/setup-matt-pocock-skills` first, as `implement-spec` requires an issue tracker to fetch the spec and tickets.

If the skill check exits non-zero, or if the issue tracker is not configured, report every unresolved dependency and link to https://github.com/mattpocock/skills or the setup instructions. Stop without starting the chain. Do not install skills, substitute another workflow, or claim a dependency was invoked when it was not.

## Workflow

1. Read the installed `implement-spec` skill and follow it for the user's spec and tickets, including its prerequisites, decisions, subagent delegation, and verification. Take the `path` of the entry whose `name` is `implement-spec` from `npx skills list --json` (project scope first; if it is absent there, from `npx skills list --json -g`) and read `<path>/SKILL.md`. If the CLI returned no path, read the `SKILL.md` in the directory the preflight reported. Do not invoke `implement-spec` through the Skill tool. The skill creates an integration branch, delegates implementation to subagents in worktrees, and merges completed tickets. Preserve its output and evidence for the next step.
2. Once implementation completes successfully on the integration branch, read the installed `pr` skill the same way (the `path` of the entry whose `name` is `pr`) and follow `<path>/SKILL.md` to prepare the PR body using the completed work and verification evidence. The `pr` skill provides a template for the PR body content but does not create the PR itself. Do not invoke `pr` through the Skill tool.
3. After preparing the PR body with `pr`, create the actual pull request using the appropriate tool for the agent and hosting platform (e.g., `gh pr create` for GitHub, `glab mr create` for GitLab, `origin pr create` for Origin). Use the prepared content as the PR body. If `implement-spec` already created a draft PR, update it to ready for review instead of creating a new one. Respect applicable permissions and user decisions.
4. Report the implementation and verification outcome, ticket resolution status, and the PR link. If a step is blocked, fails, or requires a user decision, stop and report the actual state; do not claim later steps succeeded.

Follow the installed skills' current instructions rather than copying or overriding them. Honor any required setup, user decisions, and higher-priority instructions. Do not proceed to the next step while a prerequisite remains unresolved.

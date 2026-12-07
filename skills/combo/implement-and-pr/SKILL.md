---
name: implement-and-pr
description: Chain Matt Pocock's implement and pr skills to implement a requested task and create a pull request. Use when the user invokes implement-and-pr or explicitly asks to implement work and follow it with a PR using these skills.
disable-model-invocation: true
---

# Implement and PR

## Preflight

Before doing any task work, verify that both `implement` and `pr` from [Matt Pocock's skills](https://github.com/mattpocock/skills) are available by running the bundled check script:

```bash
bash check-skills.sh implement pr
```

The check script searches for skills in this order:
1. Project scope via `skills list --json` when the `skills` command is already installed, otherwise `npx --no-yes skills list --json`. `--no-yes` is npm's negation of `--yes`: it cancels instead of installing the CLI or prompting. Do not run `npx skills list` without `--no-yes`.
2. Global scope the same way, with `-g`, for skills not found in the project.
3. Fallback to directory checking when the CLI is unavailable or refuses to run (project directories first, then global).

If the check exits non-zero, stop before any task work. Tell the user which skills are missing and that they need to install those skills themselves. You may show the install command the check printed, for example `npx skills add https://github.com/mattpocock/skills --skill implement`. Do not run it, do not offer to run it, and do not install anything. Do not substitute another workflow or claim a dependency was invoked when it was not.

## Workflow

1. Read the installed `implement` skill and follow it for the user's task, including its prerequisites, decisions, reviews, and checks. Take the `path` of the entry whose `name` is `implement` from `skills list --json`, or from `npx --no-yes skills list --json` when `skills` is not already installed (project scope first; if it is absent there, add `-g`). Do not run `npx skills list` without `--no-yes`, and do not run `npx skills add`. Read `<path>/SKILL.md`. If the CLI returned no path, read the `SKILL.md` in the directory the preflight reported. Do not invoke `implement` through the Skill tool. Preserve its output and evidence for the next step.
2. Once implementation completes successfully, read the installed `pr` skill the same way (the `path` of the entry whose `name` is `pr`) and follow `<path>/SKILL.md` to prepare the PR body using the completed work and verification evidence. The `pr` skill provides a template for the PR body content but does not create the PR itself. Do not invoke `pr` through the Skill tool.
3. After preparing the PR body with `pr`, create the actual pull request using the appropriate tool for the agent and hosting platform (e.g., `gh pr create` for GitHub, `glab mr create` for GitLab, `origin pr create` for Origin). Use the prepared content as the PR body. Respect applicable permissions and user decisions.
4. Report the implementation and verification outcome and the PR link. If a step is blocked, fails, or requires a user decision, stop and report the actual state; do not claim later steps succeeded.

Follow the installed skills' current instructions rather than copying or overriding them. Honor any required setup, user decisions, and higher-priority instructions. Do not proceed to the next step while a prerequisite remains unresolved.

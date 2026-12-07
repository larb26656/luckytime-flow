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
1. Project scope via `npx skills list --json` (checks installed project skills)
2. Global scope via `npx skills list --json -g` (for skills not found in project)
3. Fallback to directory checking when CLI unavailable (project directories first, then global)

If the check exits non-zero, report the missing skills and link to https://github.com/mattpocock/skills. Stop without starting the chain. Do not install skills, substitute another workflow, or claim a dependency was invoked when it was not.

## Workflow

1. Read the installed `implement` skill and follow it for the user's task, including its prerequisites, decisions, reviews, and checks. Take the `path` of the entry whose `name` is `implement` from `npx skills list --json` (project scope first; if it is absent there, from `npx skills list --json -g`) and read `<path>/SKILL.md`. If the CLI returned no path, read the `SKILL.md` in the directory the preflight reported. Do not invoke `implement` through the Skill tool. Preserve its output and evidence for the next step.
2. Once implementation completes successfully, read the installed `pr` skill the same way (the `path` of the entry whose `name` is `pr`) and follow `<path>/SKILL.md` to prepare the PR body using the completed work and verification evidence. The `pr` skill provides a template for the PR body content but does not create the PR itself. Do not invoke `pr` through the Skill tool.
3. After preparing the PR body with `pr`, create the actual pull request using the appropriate tool for the agent and hosting platform (e.g., `gh pr create` for GitHub, `glab mr create` for GitLab, `origin pr create` for Origin). Use the prepared content as the PR body. Respect applicable permissions and user decisions.
4. Report the implementation and verification outcome and the PR link. If a step is blocked, fails, or requires a user decision, stop and report the actual state; do not claim later steps succeeded.

Follow the installed skills' current instructions rather than copying or overriding them. Honor any required setup, user decisions, and higher-priority instructions. Do not proceed to the next step while a prerequisite remains unresolved.

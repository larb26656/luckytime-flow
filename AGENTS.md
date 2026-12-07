# Project guidance

This repository contains reusable agent skills grouped by topic, not an application. See [README.md](README.md) for the skill catalog and installation instructions.

## Working on skills

- Place each skill at `skills/<category>/<skill-name>/SKILL.md`. Give it YAML frontmatter with a repository-unique `name` and a `description` that states when to use it.
- Explicit-only or side-effecting workflow skills set `disable-model-invocation: true`. Keep explicit-invocation wording in the description, because agents other than Claude Code may ignore this field. In Claude Code, a skill with this flag cannot be invoked by the model through the Skill tool, so another skill cannot chain it that way.
- Keep instructions reusable across projects. Inspect the target project's conventions rather than hard-coding assumptions about its stack or deployment.
- When adding, moving, or removing a skill, update the appropriate plugin's `skills` list in [.claude-plugin/marketplace.json](.claude-plugin/marketplace.json) and the catalog in [README.md](README.md).
- Keep supporting scripts, assets, references, and evaluation cases inside the relevant skill directory. Update existing evaluation cases when behavior or activation rules change.
- Preserve the explicit-invocation requirements documented in the README for interaction skills. Preserve assessment-only and discussion-only boundaries where specified by a skill.
- For combo skills that depend on other skills, include the bundled `check-skills.sh` script. See [skills/combo/README.md](skills/combo/README.md) for details on the shared check approach and testing.

## Verification

- Check local skill discovery with `npx skills add . --list` after changes to skill registration or metadata. The README specifies Node.js 22.20 or later.
- Run relevant skill-specific scripts or evaluations when applicable, and check that paths, frontmatter, marketplace entries, and README links agree. Report checks that could not be run.

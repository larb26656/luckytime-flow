# Combo Skills

This directory contains workflow skills that compose separately installed [Matt Pocock skills](https://github.com/mattpocock/skills).

## Shared Check Script

Each combo skill includes a bundled `check-skills.sh` script that verifies required upstream skills are installed before starting the workflow. The script:

- Checks **project scope first**, then **global scope** (`-g`) for skills not found in the project
- Lists with `skills list --json` when that command is already installed, otherwise `npx --no-yes skills list --json`. `--no-yes` cancels instead of installing the CLI or prompting. The check never runs `npx skills add`
- Falls back to **directory checking** when the CLI is unavailable or refuses to run (project dirs first, then global)
- Exits 0 when all required skills are found. When any are missing, exits 1, names them, and prints the install command for the user to run. It does not run that command

### Why bundled per skill?

The script is **copied into each combo skill directory** rather than shared from a parent location because:

- When users install a specific skill via `npx skills add <repo> --skill <name>`, only that skill's directory is installed
- Bundling ensures each skill is self-contained and works independently
- The tradeoff: script updates must be applied to all combo skills, but each skill is guaranteed to work without external dependencies

### Testing

Run the test suite for the check script:

```bash
cd skills/combo/implement-and-pr
./tests/run-tests.sh
```

Tests verify:
- Skills found in project scope
- Skills found in global scope (when not in project)
- Missing skills: exit 1, names each skill, prints the install command, and does not run it
- Fallback behavior when CLI unavailable

The test fixtures in `tests/fixtures/` can be reused when adding new combo skills.

### JSON Output Format

`skills list --json` (or `npx --no-yes skills list --json`) returns an array of skill objects. Entries with `"status": "missing"` are lock-file records, not installed skills, and the check ignores them:

```json
[
  {
    "name": "skill-name",
    "path": "/path/to/skill",
    "scope": "project",  // or "global"
    "agents": ["Cursor"],
    "source": "/source/repo",
    "sourceUrl": null,
    "sourceType": "local",
    "renamedFrom": null,
    "status": "tracked"
  }
]
```

The check script reads the `name` field to identify installed skills.

## Adding a New Combo Skill

1. Create a new directory under `skills/combo/<skill-name>/`
2. Copy `check-skills.sh` from an existing combo skill
3. Write `SKILL.md` with frontmatter and preflight that calls `check-skills.sh` with required skill names
4. Add `evals/evals.json` with test cases (see existing combo skills for examples)
5. Update `.claude-plugin/marketplace.json` to add the skill path to the combo plugin
6. Update `README.md` catalog table with the new skill
7. Test the check script works: `bash check-skills.sh skill1 skill2`

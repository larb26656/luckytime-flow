# Combo Skills

This directory contains workflow skills that compose separately installed [Matt Pocock skills](https://github.com/mattpocock/skills).

## Shared Check Script

Each combo skill includes a bundled `check-skills.sh` script that verifies required upstream skills are installed before starting the workflow. The script:

- Checks **project scope first**, then **global scope** (`-g`) for skills not found in the project
- Lists with `npx --no-yes skills list --json`. `--no-yes` cancels instead of installing the CLI or prompting. The check never runs `npx skills add`
- Falls back to **directory checking** when the CLI is unavailable or refuses to run (project dirs first, then global)
- Exits 0 when all required skills are found. When any are missing, exits 1, names them, and prints the install command for the user to run. It does not run that command

### Why bundled per skill?

The source of truth is `shared/check-skills.sh`. Each combo skill includes a copy so it can be installed independently, including from a local path. After editing the shared script, run:

```bash
bash skills/combo/shared/sync-check-skills.sh --write
```

Check copies with `bash skills/combo/shared/sync-check-skills.sh --check`. CI runs this check on pushes and pull requests. To enable it before local commits, install Lefthook and run `lefthook install` from the repository root. The hook checks files without changing or staging them.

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

`npx --no-yes skills list --json` returns an array of skill objects. Entries with `"status": "missing"` are lock-file records, not installed skills, and the check ignores them:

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
2. Write `SKILL.md` with frontmatter and preflight that calls `check-skills.sh` with required skill names
3. Run `bash skills/combo/shared/sync-check-skills.sh --write`
4. Add `evals/evals.json` with test cases (see existing combo skills for examples)
5. Update `.claude-plugin/marketplace.json` to add the skill path to the combo plugin
6. Update `README.md` catalog table with the new skill
7. Test the check script works: `bash check-skills.sh skill1 skill2`

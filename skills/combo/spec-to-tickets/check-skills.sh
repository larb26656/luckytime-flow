#!/usr/bin/env bash
# check-skills.sh - Verify required Matt Pocock skills are installed.
# Usage: ./check-skills.sh skill1 [skill2 ...]
# Exit 0 when every named skill is present. Exit 1 when any are missing.
# Never installs skills and never runs `npx skills add`.

set -euo pipefail

if [[ $# -eq 0 ]]; then
    echo "Usage: check-skills.sh skill1 [skill2 ...]" >&2
    exit 1
fi

REQUIRED_SKILLS=("$@")
FOUND_SKILLS=()

# List skills that are already installed.
# `skills list` only reads the local install; it does not prompt or install.
# Bare `npx skills` installs the npm package when it is not cached, and on a TTY
# it prompts ("Need to install the following packages"). `--no-yes` is npm's
# negation of the documented `--yes` flag and cancels instead of installing or prompting.
list_skills_json() {
    local scope_flag="$1"
    if command -v skills >/dev/null 2>&1; then
        if [[ -n "$scope_flag" ]]; then
            skills list --json "$scope_flag"
        else
            skills list --json
        fi
        return
    fi
    if command -v npx >/dev/null 2>&1; then
        if [[ -n "$scope_flag" ]]; then
            npx --no-yes skills list --json "$scope_flag"
        else
            npx --no-yes skills list --json
        fi
        return
    fi
    return 1
}

# Print names from `skills list --json` that are actually on disk.
# Lock entries with status "missing" or a null path are not installed.
present_names() {
    node -e '
        let raw = "";
        process.stdin.setEncoding("utf8");
        process.stdin.on("data", (chunk) => { raw += chunk; });
        process.stdin.on("end", () => {
            let data;
            try { data = JSON.parse(raw); } catch { process.exit(2); }
            if (!Array.isArray(data)) process.exit(2);
            const want = new Set(process.argv.slice(1));
            for (const skill of data) {
                if (!skill || typeof skill.name !== "string" || !want.has(skill.name)) continue;
                if (skill.status === "missing" || !skill.path) continue;
                console.log(skill.name);
            }
        });
    ' "${REQUIRED_SKILLS[@]}"
}

already_found() {
    local skill="$1"
    local found
    for found in "${FOUND_SKILLS[@]+"${FOUND_SKILLS[@]}"}"; do
        if [[ "$found" == "$skill" ]]; then
            return 0
        fi
    done
    return 1
}

check_skills_at_scope() {
    local scope_flag="$1"
    local scope_name="$2"
    local json_output=""
    local names=""

    if json_output=$(list_skills_json "$scope_flag" 2>/dev/null) && names=$(printf '%s\n' "$json_output" | present_names 2>/dev/null); then
        local skill
        for skill in "${REQUIRED_SKILLS[@]}"; do
            if already_found "$skill"; then
                continue
            fi
            if printf '%s\n' "$names" | grep -qx "$skill"; then
                FOUND_SKILLS+=("$skill")
                echo "✓ Found '$skill' in $scope_name scope" >&2
            fi
        done
        return 0
    fi

    # CLI missing, refused to install, or output was not usable: look on disk.
    local skill_dirs=()
    if [[ "$scope_name" == "project" ]]; then
        skill_dirs=(".agents/skills" ".cursor/skills" ".claude/skills" "skills")
    else
        skill_dirs=("$HOME/.cursor/skills" "$HOME/.claude/skills" "$HOME/.config/cursor/skills")
    fi

    local skill dir
    for skill in "${REQUIRED_SKILLS[@]}"; do
        if already_found "$skill"; then
            continue
        fi
        for dir in "${skill_dirs[@]}"; do
            if [[ -f "$dir/$skill/SKILL.md" ]] && grep -q "^name: $skill$" "$dir/$skill/SKILL.md" 2>/dev/null; then
                FOUND_SKILLS+=("$skill")
                echo "✓ Found '$skill' in $scope_name scope (directory: $dir/$skill)" >&2
                break
            fi
        done
    done
}

check_skills_at_scope "" "project"
check_skills_at_scope "-g" "global"

MISSING_SKILLS=()
for skill in "${REQUIRED_SKILLS[@]}"; do
    if ! already_found "$skill"; then
        MISSING_SKILLS+=("$skill")
    fi
done

if [[ ${#MISSING_SKILLS[@]} -gt 0 ]]; then
    echo "" >&2
    echo "Missing required skills:" >&2
    for skill in "${MISSING_SKILLS[@]}"; do
        echo "  - $skill" >&2
    done
    echo "Stop. The user must install these skills. Do not run the commands below and do not offer to install them:" >&2
    for skill in "${MISSING_SKILLS[@]}"; do
        echo "  npx skills add https://github.com/mattpocock/skills --skill $skill" >&2
    done
    exit 1
fi

echo "" >&2
echo "✓ All required skills found" >&2
exit 0

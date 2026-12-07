#!/usr/bin/env bash
# check-skills.sh - Verify required Matt Pocock skills are installed
# Usage: ./check-skills.sh skill1 skill2 ...
# Exit 0 if all skills found, exit 1 if any missing

set -euo pipefail

REQUIRED_SKILLS=("$@")
MISSING_SKILLS=()
FOUND_SKILLS=()

# Check skills at given scope (project or global)
check_skills_at_scope() {
    local scope_flag="$1"
    local scope_name="$2"
    
    # Try to get skills list via CLI
    if command -v npx >/dev/null 2>&1; then
        local json_output
        if json_output=$(npx skills list --json $scope_flag 2>/dev/null); then
            for skill in "${REQUIRED_SKILLS[@]}"; do
                # Skip if already found
                if [[ " ${FOUND_SKILLS[@]:-} " =~ " ${skill} " ]]; then
                    continue
                fi
                if echo "$json_output" | grep -q "\"name\": \"$skill\""; then
                    FOUND_SKILLS+=("$skill")
                    echo "✓ Found '$skill' in $scope_name scope" >&2
                fi
            done
            return 0
        fi
    fi
    
    # Fallback: check directories
    local skill_dirs=()
    if [[ "$scope_name" == "project" ]]; then
        skill_dirs=(".agents/skills" ".cursor/skills" ".claude/skills" "skills")
    else
        skill_dirs=("$HOME/.cursor/skills" "$HOME/.claude/skills" "$HOME/.config/cursor/skills")
    fi
    
    for skill in "${REQUIRED_SKILLS[@]}"; do
        # Skip if already found
        if [[ " ${FOUND_SKILLS[@]:-} " =~ " ${skill} " ]]; then
            continue
        fi
        for dir in "${skill_dirs[@]}"; do
            if [[ -f "$dir/$skill/SKILL.md" ]]; then
                if grep -q "^name: $skill$" "$dir/$skill/SKILL.md" 2>/dev/null; then
                    FOUND_SKILLS+=("$skill")
                    echo "✓ Found '$skill' in $scope_name scope (directory: $dir/$skill)" >&2
                    break
                fi
            fi
        done
    done
}

# Check project scope first
check_skills_at_scope "" "project"

# Check global scope for any skills not found in project
check_skills_at_scope "-g" "global"

# Determine which skills are missing
for skill in "${REQUIRED_SKILLS[@]}"; do
    if [[ ! " ${FOUND_SKILLS[@]:-} " =~ " ${skill} " ]]; then
        MISSING_SKILLS+=("$skill")
    fi
done

# Report results
if [[ ${#MISSING_SKILLS[@]} -gt 0 ]]; then
    echo "" >&2
    echo "✗ Missing required skills:" >&2
    for skill in "${MISSING_SKILLS[@]}"; do
        echo "  - $skill" >&2
    done
    echo "" >&2
    echo "Install from https://github.com/mattpocock/skills" >&2
    exit 1
fi

echo "" >&2
echo "✓ All required skills found" >&2
exit 0

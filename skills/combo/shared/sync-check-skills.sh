#!/usr/bin/env bash
set -euo pipefail

shared_dir=$(cd "$(dirname "$0")" && pwd)
combo_dir=$(dirname "$shared_dir")
mode=${1:---check}
if [[ "$mode" != "--check" && "$mode" != "--write" ]]; then
    echo "Usage: $0 [--check|--write]" >&2
    exit 2
fi

failed=0
for skill_file in "$combo_dir"/*/SKILL.md; do
    skill_dir=$(dirname "$skill_file")
    target="$skill_dir/check-skills.sh"
    if [[ "$mode" == "--write" ]]; then
        cp "$shared_dir/check-skills.sh" "$target"
    elif ! cmp -s "$shared_dir/check-skills.sh" "$target"; then
        echo "Out of sync: $target" >&2
        failed=1
    fi
done
if [[ "$failed" -ne 0 ]]; then
    echo "Run bash skills/combo/shared/sync-check-skills.sh --write" >&2
fi
exit "$failed"

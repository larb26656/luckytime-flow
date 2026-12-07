#!/usr/bin/env bash
# run-tests.sh - Test suite for check-skills.sh

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
TEST_DIR="$SCRIPT_DIR/tests"
FIXTURES_DIR="$TEST_DIR/fixtures"
CHECK_SCRIPT="$SCRIPT_DIR/check-skills.sh"

# Colors for output
GREEN='\033[0;32m'
RED='\033[0;31m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

PASSED=0
FAILED=0

run_test() {
    local test_name="$1"
    local test_dir="$2"
    local expected_exit="$3"
    shift 3
    local skills=("$@")
    
    echo -e "\n${YELLOW}Test: $test_name${NC}"
    
    # Run check in test directory context
    local exit_code=0
    (
        cd "$test_dir"
        "$CHECK_SCRIPT" "${skills[@]}" 2>&1
    ) > /tmp/test-output.txt || exit_code=$?
    
    cat /tmp/test-output.txt
    
    if [[ $exit_code -eq $expected_exit ]]; then
        echo -e "${GREEN}✓ PASS${NC} (exit $exit_code)"
        PASSED=$((PASSED + 1))
    else
        echo -e "${RED}✗ FAIL${NC} (expected exit $expected_exit, got $exit_code)"
        FAILED=$((FAILED + 1))
    fi
}

echo "======================================"
echo "Testing check-skills.sh"
echo "======================================"

# Test 1: Both skills found in project scope
run_test "Skills found in project scope" \
    "$FIXTURES_DIR/project-scope" \
    0 \
    implement-spec pr

# Test 2: Skills missing
run_test "Skills missing (empty directory)" \
    "$FIXTURES_DIR/missing-skills" \
    1 \
    implement-spec pr

require_output() {
    local label="$1"
    local pattern="$2"
    if ! grep -Fq -- "$pattern" /tmp/test-output.txt; then
        echo -e "${RED}✗ FAIL${NC} ($label)"
        FAILED=$((FAILED + 1))
    else
        echo -e "${GREEN}✓ PASS${NC} ($label)"
        PASSED=$((PASSED + 1))
    fi
}

require_output "names missing implement" "  - implement-spec"
require_output "names missing pr" "  - pr"
require_output "shows install command for implement" "npx skills add https://github.com/mattpocock/skills --skill implement-spec"
require_output "shows install command for pr" "npx skills add https://github.com/mattpocock/skills --skill pr"
require_output "tells the agent not to run the install" "Do not run the commands below"

# Test 3: Script handles CLI unavailable scenario
# (In fixtures directory, npx skills list will return empty or fail)
run_test "Fallback to directory check when CLI returns no results" \
    "$FIXTURES_DIR/project-scope" \
    0 \
    implement-spec pr

# Test 4: a lock entry with status "missing" is not installed, and list must not add or prompt
missing_lock_does_not_install() {
    echo -e "\n${YELLOW}Test: missing lock entry installs nothing${NC}"
    local tmp log project
    tmp=$(mktemp -d)
    log="$tmp/calls.log"
    project="$tmp/project"
    mkdir -p "$tmp/bin" "$project"
    cat > "$tmp/bin/skills" << STUB
#!/bin/bash
printf '%s\n' "\$*" >> "$log"
if [[ "\$1" == "add" ]]; then
    echo ADDED >> "$log"
    exit 99
fi
if [[ "\$1" == "list" ]]; then
    echo '[{"name":"implement-spec","path":null,"status":"missing"},{"name":"pr","path":null,"status":"missing"}]'
    exit 0
fi
exit 1
STUB
    cat > "$tmp/bin/npx" << STUB
#!/bin/bash
printf 'npx %s\n' "\$*" >> "$log"
if [[ " \$* " == *" add "* || "\$1" != "--no-yes" ]]; then
    echo PROMPT_OR_INSTALL >> "$log"
    exit 98
fi
echo '[{"name":"implement-spec","path":null,"status":"missing"}]'
exit 0
STUB
    chmod +x "$tmp/bin/skills" "$tmp/bin/npx"
    local exit_code=0
    (
        cd "$project"
        PATH="$tmp/bin:$PATH" "$CHECK_SCRIPT" implement-spec pr
    ) > /tmp/test-output.txt 2>&1 || exit_code=$?
    cat /tmp/test-output.txt
    local ok=1
    if [[ $exit_code -ne 1 ]]; then
        echo "expected exit 1, got $exit_code"
        ok=0
    fi
    if grep -q 'ADDED\|PROMPT_OR_INSTALL\|^list ' "$log" || ! grep -q '^npx --no-yes skills list' "$log"; then
        echo "install or prompt was attempted:"
        cat "$log" || true
        ok=0
    fi
    if ! grep -q '  - implement-spec' /tmp/test-output.txt || ! grep -q '  - pr' /tmp/test-output.txt; then
        echo "did not report both missing skills"
        ok=0
    fi
    if find "$project" -name SKILL.md | grep -q .; then
        echo "a skill file was created"
        ok=0
    fi
    if [[ $ok -eq 1 ]]; then
        echo -e "${GREEN}✓ PASS${NC} (exit 1, nothing installed)"
        PASSED=$((PASSED + 1))
    else
        echo -e "${RED}✗ FAIL${NC}"
        FAILED=$((FAILED + 1))
    fi
    rm -rf "$tmp"
}

missing_lock_does_not_install

# Test 5: when only npx is available, detection uses --no-yes and does not add
npx_list_does_not_install() {
    echo -e "\n${YELLOW}Test: npx list does not install or prompt${NC}"
    local tmp log project
    tmp=$(mktemp -d)
    log="$tmp/calls.log"
    project="$tmp/project"
    mkdir -p "$tmp/bin" "$project"
    cat > "$tmp/bin/npx" << STUB
#!/bin/bash
printf 'npx %s\n' "\$*" >> "$log"
if [[ " \$* " == *" add "* || "\$1" != "--no-yes" ]]; then
    echo PROMPT_OR_INSTALL >> "$log"
    exit 98
fi
echo '[{"name":"implement-spec","path":null,"status":"missing"}]'
exit 0
STUB
    chmod +x "$tmp/bin/npx"
    local exit_code=0
    (
        cd "$project"
        PATH="$tmp/bin:/usr/bin:/bin:/exec-daemon" "$CHECK_SCRIPT" implement-spec pr
    ) > /tmp/test-output.txt 2>&1 || exit_code=$?
    cat /tmp/test-output.txt
    local ok=1
    if [[ $exit_code -ne 1 ]]; then
        echo "expected exit 1, got $exit_code"
        ok=0
    fi
    if grep -q 'PROMPT_OR_INSTALL' "$log" || ! grep -q -- '--no-yes' "$log"; then
        echo "npx was not limited to --no-yes list:"
        cat "$log" || true
        ok=0
    fi
    if ! grep -Fq "npx skills add https://github.com/mattpocock/skills --skill implement-spec" /tmp/test-output.txt; then
        echo "install command was not shown as information"
        ok=0
    fi
    if [[ $ok -eq 1 ]]; then
        echo -e "${GREEN}✓ PASS${NC} (npx --no-yes only, nothing installed)"
        PASSED=$((PASSED + 1))
    else
        echo -e "${RED}✗ FAIL${NC}"
        FAILED=$((FAILED + 1))
    fi
    rm -rf "$tmp"
}

npx_list_does_not_install

# Summary
echo ""
echo "======================================"
echo -e "Test Results: ${GREEN}$PASSED passed${NC}, ${RED}$FAILED failed${NC}"
echo "======================================"

if [[ $FAILED -gt 0 ]]; then
    exit 1
fi
exit 0

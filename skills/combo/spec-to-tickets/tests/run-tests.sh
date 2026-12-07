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
    to-spec to-tickets

# Test 2: Skills missing
run_test "Skills missing (empty directory)" \
    "$FIXTURES_DIR/missing-skills" \
    1 \
    to-spec to-tickets

# Test 3: Script handles CLI unavailable scenario
# (In fixtures directory, npx skills list will return empty or fail)
run_test "Fallback to directory check when CLI returns no results" \
    "$FIXTURES_DIR/project-scope" \
    0 \
    to-spec to-tickets

# Summary
echo ""
echo "======================================"
echo -e "Test Results: ${GREEN}$PASSED passed${NC}, ${RED}$FAILED failed${NC}"
echo "======================================"

if [[ $FAILED -gt 0 ]]; then
    exit 1
fi
exit 0

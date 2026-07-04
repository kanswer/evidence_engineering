#!/usr/bin/env bash
# verify_claude_md.sh
# Quick verification that ~/.claude/CLAUDE.md exists and contains all required
# Evidence Engineering sections. Exit code 0 = all checks pass, 1 = failure.

set -u

CLAUDE_MD="${HOME}/.claude/CLAUDE.md"
PASS=0
FAIL=0

# --- colour helpers (disabled if stdout is not a terminal) ---
if [ -t 1 ]; then
    GREEN='\033[0;32m'
    RED='\033[0;31m'
    YELLOW='\033[0;33m'
    BOLD='\033[1m'
    RESET='\033[0m'
else
    GREEN=''; RED=''; YELLOW=''; BOLD=''; RESET=''
fi

pass() { printf "  ${GREEN}PASS${RESET}  %s\n" "$1"; PASS=$((PASS + 1)); }
fail() { printf "  ${RED}FAIL${RESET}  %s\n" "$1"; FAIL=$((FAIL + 1)); }
warn() { printf "  ${YELLOW}WARN${RESET}  %s\n" "$1"; }

printf "${BOLD}=== CLAUDE.md Verification ===${RESET}\n"
printf "Target: %s\n\n" "$CLAUDE_MD"

# ------------------------------------------------------------------
# 1. File existence
# ------------------------------------------------------------------
printf "${BOLD}[1/3] File existence${RESET}\n"
if [ -f "$CLAUDE_MD" ]; then
    pass "File exists at $CLAUDE_MD"
else
    fail "File not found: $CLAUDE_MD"
    printf "\n${RED}Cannot continue without the file.${RESET}\n"
    exit 1
fi

# ------------------------------------------------------------------
# 2. Required sections
# ------------------------------------------------------------------
printf "${BOLD}[2/3] Required sections${RESET}\n"

declare -a REQUIRED_HEADINGS=(
    "Evidence Engineering"
    "Core Principles"
    "Evidence Grading"
    "Evidence Rules"
    "Evidence Format"
    "Verification Protocol"
    "Failure Handling"
    "Human Intervention"
    "Workflows"
    "Enforcement"
)

for heading in "${REQUIRED_HEADINGS[@]}"; do
    if grep -q "$heading" "$CLAUDE_MD"; then
        pass "Heading found: \"$heading\""
    else
        fail "Heading missing: \"$heading\""
    fi
done

# Key-content sanity checks (label, pattern)
check_key_content() {
    local label="$1"
    local pattern="$2"
    if grep -q "$pattern" "$CLAUDE_MD"; then
        pass "Key content present: $label"
    else
        fail "Key content missing: $label (expected pattern: \"$pattern\")"
    fi
}

check_key_content "Evidence grade A (Verified)"    "Verified"
check_key_content "Evidence grade D (Not acceptable)" "NOT ACCEPTABLE"
check_key_content "C-grade label marker"           "unverified"
check_key_content "Mandatory intervention trigger" "Mandatory"

# ------------------------------------------------------------------
# 3. File stats
# ------------------------------------------------------------------
printf "${BOLD}[3/3] File statistics${RESET}\n"

LINE_COUNT=$(wc -l < "$CLAUDE_MD" | tr -d ' ')
WORD_COUNT=$(wc -w < "$CLAUDE_MD" | tr -d ' ')

# Portable file size (macOS uses stat -f, Linux uses stat -c)
if stat -c '%s' "$CLAUDE_MD" >/dev/null 2>&1; then
    BYTE_COUNT=$(stat -c '%s' "$CLAUDE_MD")
else
    BYTE_COUNT=$(stat -f '%z' "$CLAUDE_MD")
fi

printf "  %-14s %s\n" "Lines:" "$LINE_COUNT"
printf "  %-14s %s\n" "Words:" "$WORD_COUNT"
printf "  %-14s %s bytes\n" "Size:" "$BYTE_COUNT"
printf "  %-14s %s\n" "Last modified:" "$(stat -f '%Sm' -t '%Y-%m-%d %H:%M:%S' "$CLAUDE_MD" 2>/dev/null || stat -c '%y' "$CLAUDE_MD" 2>/dev/null | cut -d. -f1)"

# Sanity thresholds
if [ "$LINE_COUNT" -lt 50 ]; then
    warn "File is shorter than expected (<50 lines). Rules may be incomplete."
elif [ "$LINE_COUNT" -gt 500 ]; then
    warn "File is unusually long (>500 lines). CLAUDE.md should stay concise."
else
    pass "Line count within expected range (50-500): $LINE_COUNT"
fi

# ------------------------------------------------------------------
# Summary
# ------------------------------------------------------------------
TOTAL=$((PASS + FAIL))
printf "\n${BOLD}=== Summary ===${RESET}\n"
printf "  Passed : %d / %d\n" "$PASS" "$TOTAL"
printf "  Failed : %d / %d\n" "$FAIL" "$TOTAL"

if [ "$FAIL" -eq 0 ]; then
    printf "\n${GREEN}${BOLD}All checks passed.${RESET}\n"
    exit 0
else
    printf "\n${RED}${BOLD}%d check(s) failed — review CLAUDE.md.${RESET}\n" "$FAIL"
    exit 1
fi

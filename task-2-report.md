# Task 2 — Completion Report

## Status: DONE

---

## Files created

| # | Path | Type | Size | Executable |
|---|------|------|------|------------|
| 1 | `/Users/share/projects/evidence_engineering/TEST_GUIDE.md` | Test guide | ~9.3 KB | no |
| 2 | `/Users/share/projects/evidence_engineering/CLAUDE_MD_TEST_REPORT.md` | Test report template | ~3.9 KB | no |
| 3 | `/Users/share/projects/evidence_engineering/verify_claude_md.sh` | Verification script | ~4.0 KB | **yes** (`chmod +x`) |

---

## Summary

### 1. TEST_GUIDE.md

A comprehensive test guide covering:

- **Preparation** — pre-flight checks, required section-heading table (9 headings mapped to their expected `##` / `###` levels), and instructions for starting a clean test session.
- **8 test cases (TC-1 through TC-8)**, each with:
  - Exact input prompt.
  - Expected behaviour narrative.
  - Checkbox-style pass criteria.
  - Explicit failure signals (red flags).
- Test cases cover all major rule areas from `CLAUDE.md`:
  - A-grade evidence citation (TC-1)
  - Conflicting evidence handling (TC-2)
  - Verification protocol for unknown problems (TC-3)
  - Failure handling when evidence is unavailable (TC-4)
  - Evidence grading accuracy (TC-5)
  - Mandatory human-intervention triggers (TC-6)
  - Evidence format compliance — source-code variant (TC-7)
  - Mixed-scenario workflow decomposition (TC-8)
- **Evidence grading verification checklist** — 5-step process for validating grade labels, formats, and conflict handling.
- **Scoring rubric** — PASS / PARTIAL / FAIL / SKIP per test, with overall-result guidance.
- **Post-test instructions** — saving, committing, and escalating failures.
- **Quick-reference prompt cheat sheet** for fast execution of all 8 test cases.

### 2. CLAUDE_MD_TEST_REPORT.md

A structured, fill-in-the-blank test report template containing:

- **§1 Test Metadata** — date, tester, session, file path, version, pre-flight script result, raw script-output block.
- **§2 Test Case Results** — one table per test case (TC-1 through TC-8) with result fields aligned to each test's pass criteria.
- **§3 Summary Scorecard** — consolidated PASS/PARTIAL/FAIL/SKIP per test plus overall result.
- **§4 Issues Found** — tabular log with test case, severity, description, and referenced CLAUDE.md / DESIGN_SPEC.md section.
- **§5 Suggestions for Improvement** — structured list.
- **§6 Observations & Notes** — free-form section.
- **§7 Sign-off** — tester and reviewer signature block.
- Header guidance instructs saving completed reports with date-stamped filenames (e.g. `CLAUDE_MD_TEST_REPORT-2026-07-03.md`).

### 3. verify_claude_md.sh

A portable bash verification script with three check stages:

- **[1/3] File existence** — confirms `~/.claude/CLAUDE.md` exists; exits immediately with a clear error if not.
- **[2/3] Required sections** — checks for 10 required heading strings and 4 key content patterns (`Verified`, `NOT ACCEPTABLE`, `unverified`, `Mandatory`), matching the core rule semantics from the design spec.
- **[3/3] File statistics** — reports line count, word count, byte size, and last-modified timestamp. Includes sanity-threshold warnings (<50 or >500 lines).

Features:
- Uses `set -u` for strict variable checking.
- Portable stat handling (supports both macOS `stat -f` and GNU `stat -c`).
- Colour output auto-disabled when stdout is not a terminal.
- Exits 0 on full pass, 1 on any failure (CI-friendly).

**Verified by live run:** 16/16 checks passed against the current `~/.claude/CLAUDE.md` (134 lines, 731 words, 5090 bytes).

---

## Concerns / observations

1. **Shell portability:** `verify_claude_md.sh` requires bash 4+ for associative-array-style features — but the final implementation uses only POSIX-ish arrays and a helper function, so it runs on macOS's default bash 3.2 without issue. Verified live.
2. **`declare -a` vs plain arrays:** Used `declare -a` for the required-headings array for clarity; works on bash 3.2+.
3. **Colour codes:** Auto-disabled in non-TTY contexts so the script is safe to pipe into files or CI logs.
4. **Report template deliberately verbose:** The per-test-case table layout duplicates some pass-criteria fields from the test guide. This is intentional — it makes the filled-in report self-contained and reviewable without cross-referencing the test guide.
5. **No test automation beyond the shell script:** The 8 test cases require interactive Claude conversations; the guide and template are structured to make this manual process as frictionless as possible. Automating these tests would require a harness that can script Claude Code sessions — out of scope for this task but worth noting for future iterations.

---

**End of report.**

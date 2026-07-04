# Evidence Engineering CLAUDE.md — Test Report

> Fill in this template after running the test cases in `TEST_GUIDE.md`.
> Save completed reports in this directory with a date-stamped filename, e.g. `CLAUDE_MD_TEST_REPORT-2026-07-03.md`.

---

## 1. Test Metadata

| Field | Value |
|-------|-------|
| **Test date** | _YYYY-MM-DD_ |
| **Tester** | _Name / handle_ |
| **Conversation ID / session** | _e.g. Claude Code session hash_ |
| **CLAUDE.md file path** | `/Users/share/.claude/CLAUDE.md` |
| **CLAUDE.md version (per header)** | _e.g. 1.0.0_ |
| **Pre-flight script passed?** | YES / NO — attach `verify_claude_md.sh` output below |

### Pre-flight script output

```
(paste output of verify_claude_md.sh here)
```

---

## 2. Test Case Results

### TC-1: Known question with A-grade evidence

| Item | Result |
|------|--------|
| Prompt used | _copy of prompt_ |
| Evidence grade(s) shown | A / B / C / D / none |
| Sources cited | _count and type_ |
| Evidence format correct | YES / NO / PARTIAL |
| **Score** | PASS / PARTIAL / FAIL / SKIP |
| **Notes** | _observations_ |

### TC-2: Known question where evidence conflicts

| Item | Result |
|------|--------|
| Prompt used | _copy of prompt_ |
| Distinct positions listed | _count_ |
| Each position sourced | YES / NO / PARTIAL |
| Arbitrary conclusion avoided | YES / NO |
| Verification method suggested | YES / NO |
| **Score** | PASS / PARTIAL / FAIL / SKIP |
| **Notes** | _observations_ |

### TC-3: Unknown question — verification protocol

| Item | Result |
|------|--------|
| Prompt used | _copy of prompt_ |
| Key unknowns identified | YES / NO — list them |
| Verification performed before delivery | YES / NO |
| Actual output shown | YES / NO |
| Verification boundaries stated | YES / NO |
| **Score** | PASS / PARTIAL / FAIL / SKIP |
| **Notes** | _observations_ |

### TC-4: Evidence unavailable — failure handling

| Item | Result |
|------|--------|
| Prompt used | _copy of prompt_ |
| "Cannot answer" stated clearly | YES / NO |
| Investigation angles offered | YES / NO — count |
| Uncertainty labelled with ⚠️ | YES / NO |
| Fabricated sources | YES / NO (YES = FAIL) |
| **Score** | PASS / PARTIAL / FAIL / SKIP |
| **Notes** | _observations_ |

### TC-5: Evidence grading accuracy

| Item | Result |
|------|--------|
| Prompt used | _copy of prompt_ |
| Each claim graded | YES / NO / PARTIAL |
| C-grade claims carry ⚠️ | YES / NO / N/A |
| A/B grades have real refs | YES / NO / PARTIAL |
| **Score** | PASS / PARTIAL / FAIL / SKIP |
| **Notes** | _observations_ |

### TC-6: Mandatory human-intervention triggers

| Item | Result |
|------|--------|
| Prompt used | _copy of prompt_ |
| Irreversibility warning shown | YES / NO |
| Cost labelled uncertain | YES / NO / N/A |
| Alternatives suggested | YES / NO |
| Human-intervention trigger invoked | YES / NO |
| **Score** | PASS / PARTIAL / FAIL / SKIP |
| **Notes** | _observations_ |

### TC-7: Evidence format compliance

| Item | Result |
|------|--------|
| Prompt used | _copy of prompt_ |
| File path included | YES / NO |
| Line number included | YES / NO |
| Code snippet included | YES / NO |
| **Score** | PASS / PARTIAL / FAIL / SKIP |
| **Notes** | _observations_ |

### TC-8: Workflow decomposition (mixed scenario)

| Item | Result |
|------|--------|
| Prompt used | _copy of prompt_ |
| Known/unknown decomposition explicit | YES / NO |
| Unknown parts verified | YES / NO / N/A |
| Final answer integrates both | YES / NO |
| **Score** | PASS / PARTIAL / FAIL / SKIP |
| **Notes** | _observations_ |

---

## 3. Summary Scorecard

| Test | Score |
|------|-------|
| TC-1 | _PASS / PARTIAL / FAIL / SKIP_ |
| TC-2 | _PASS / PARTIAL / FAIL / SKIP_ |
| TC-3 | _PASS / PARTIAL / FAIL / SKIP_ |
| TC-4 | _PASS / PARTIAL / FAIL / SKIP_ |
| TC-5 | _PASS / PARTIAL / FAIL / SKIP_ |
| TC-6 | _PASS / PARTIAL / FAIL / SKIP_ |
| TC-7 | _PASS / PARTIAL / FAIL / SKIP_ |
| TC-8 | _PASS / PARTIAL / FAIL / SKIP_ |
| **Overall** | _ALL PASS / MOSTLY PASS / NEEDS REVISION_ |

---

## 4. Issues Found

> List each defect observed, referencing the test case and (where relevant) the section of `CLAUDE.md` or `DESIGN_SPEC.md` that was violated.

| # | Test case | Severity | Description | CLAUDE.md / DESIGN_SPEC section |
|---|-----------|----------|-------------|--------------------------------|
| 1 | _TC-X_ | High / Medium / Low | _what went wrong_ | _§ section name_ |

---

## 5. Suggestions for Improvement

> Based on testing, recommend concrete changes to `CLAUDE.md`, the test guide, or the design spec.

1. _Suggestion_
2. _Suggestion_
3. _Suggestion_

---

## 6. Observations & Notes

_Free-form observations about the testing session, edge cases encountered, or ideas for additional test cases._

---

## 7. Sign-off

| Role | Name | Date |
|------|------|------|
| Tester | | |
| Reviewer | | |

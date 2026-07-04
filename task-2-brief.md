### Task 2: Test the CLAUDE.md Rules

**Files:**
- Test: Start a new conversation and verify rules are followed

- [ ] **Step 1: Start a new conversation**

Open a new Claude conversation to ensure CLAUDE.md is loaded fresh.

- [ ] **Step 2: Test known question with evidence**

Ask: "What is Python's GIL?"  
Expected: Response includes evidence citations (official docs, source code locations) with evidence grades labeled.

- [ ] **Step 3: Test unknown question with verification**

Ask: "Implement a new feature using a library you're unfamiliar with"  
Expected: AI identifies key unknowns, builds verification, shows actual execution results before delivering.

- [ ] **Step 4: Test failure handling**

Ask a question where evidence is unavailable or conflicts  
Expected: AI provides direction, suggests resources, labels uncertainty, doesn't just say "I don't know"

- [ ] **Step 5: Verify evidence grading**

Check that responses:
- Use A-grade evidence when available (actual code output, official docs)
- Label C-grade evidence with "⚠️ unverified" warnings
- Never provide D-grade (unsupported assertions)

- [ ] **Step 6: Document test results**

Create a test report noting:
- Which rules were followed correctly
- Any issues or gaps
- Suggestions for improvement

Save to: `/Users/share/projects/evidence_engineering/CLAUDE_MD_TEST_REPORT.md`

---

## Self-Review Checklist

After completing the plan, verify:

- [ ] CLAUDE.md is concise and actionable (not a full spec copy)
- [ ] All core principles from design spec are represented
- [ ] Evidence grading rules are clear and enforceable
- [ ] Verification protocol is practical and specific
- [ ] Failure handling covers all scenarios from design spec
- [ ] File location is correct (~/.claude/CLAUDE.md)
- [ ] References to full design spec are included
- [ ] Rules are mandatory and enforceable by AI assistants

---

## Execution Handoff

**Plan complete and saved to `/Users/share/projects/evidence_engineering/plans/2026-07-03-claude-md-implementation.md`**

**Two execution options:**

**1. Subagent-Driven (recommended)** - I dispatch a fresh subagent per task, review between tasks, fast iteration

**2. Inline Execution** - Execute tasks in this session using executing-plans, batch execution with checkpoints

**Which approach?**

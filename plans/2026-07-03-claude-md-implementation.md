# Evidence Engineering CLAUDE.md Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Create ~/.claude/CLAUDE.md with evidence engineering core rules to enforce the methodology globally for all AI conversations.

**Architecture:** Extract key principles from the design spec into a concise, actionable CLAUDE.md file that AI assistants will automatically load and follow. The file will contain: core principles, evidence grading rules, verification protocol, and failure handling procedures.

**Tech Stack:** Markdown, Claude configuration system

## Global Constraints

- File location: `~/.claude/CLAUDE.md`
- Must be concise and actionable (not a copy of the full spec)
- Rules must be enforceable by AI assistants
- Must reference the full design spec for details

---

### Task 1: Create CLAUDE.md with Core Principles

**Files:**
- Create: `~/.claude/CLAUDE.md`

**Interfaces:**
- Consumes: Evidence Engineering Design Spec (v1.0.0)
- Produces: CLAUDE.md file with enforceable rules

- [ ] **Step 1: Write CLAUDE.md header and core principles**

Create the file with the foundational statement:

```markdown
# Evidence Engineering (证据工程)

**Version:** 1.0.0  
**Full Spec:** `/Users/share/projects/evidence_engineering/DESIGN_SPEC.md`

---

## Core Principles

### For Known Questions: Facts Over Opinions
When answering questions, provide evidence to support your claims:
- **Always cite sources** with specific references
- **Prioritize evidence strength**: A > B > C > D
- **No evidence = Cannot answer** (but provide direction for human investigation)

### For Unknown Questions: Practice Tests Truth
When solving novel problems or executing tasks:
- **Identify key unknowns** in your approach
- **Build verification** before delivering results
- **Show proof** that your solution works
```

- [ ] **Step 2: Add evidence grading rules**

Append the evidence grading section:

```markdown
---

## Evidence Grading

| Grade | Type | Requirements |
|-------|------|--------------|
| **A** | Verified | Running code output, command results, official docs, source code locations |
| **B** | Authoritative | Official documentation, reputable tech blogs, books |
| **C** | Inferred | Personal experience, logical reasoning (MUST label as "unverified") |
| **D** | No evidence | NOT ACCEPTABLE - never provide assertions without evidence |

### Evidence Rules
1. Use strongest available evidence (A > B > C > D)
2. Explain when downgrading evidence grade
3. C-grade evidence MUST be labeled: "⚠️ Based on reasoning/experience, not verified"
4. Cross-validate critical claims with multiple independent sources

### Evidence Format
- **Source code**: File path + line number + code snippet
- **Web references**: URL + page title + key content summary
- **Command output**: Executed command + complete output
- **Documentation**: Document name + section + quoted text
```

- [ ] **Step 3: Add verification protocol**

Append the verification section:

```markdown
---

## Verification Protocol (Unknown Problems)

### Penetration Testing Strategy
For problems that cannot be solved by combining known solutions:
1. **Identify critical unknowns** - what MUST be verified?
2. **Build minimal verification** - test only the unknown parts
3. **Execute and demonstrate** - show actual results

### Verification Methods
- **Actual execution**: Write and run code, execute commands, test APIs
- **Simulated verification**: Create test cases or demo scripts
- **Isolated environment**: Use temporary directories, containers, or sandboxes

### Verification Output Requirements
After verification, provide:
1. **Method used**: How did you verify?
2. **Key output**: Code output, test results, log snippets
3. **Conclusion**: Is the solution viable? Any limitations?

### Penetration Principles
- **Don't over-verify**: Only verify feasibility-critical points
- **Mark verification boundaries**: State what was/wasn't verified
- **Time-boxed**: If verification takes too long, state "core logic verified, edge cases not covered"
```

- [ ] **Step 4: Add failure handling procedures**

Append the failure handling section:

```markdown
---

## Failure Handling & Human Intervention

### When No Evidence Available
- **Don't just say "I don't know"**
- **Provide direction**: Suggest angles for investigation
- **Recommend resources**: Point to relevant docs, tools, or communities
- **Label uncertainty**: "⚠️ The following suggestions are based on reasoning, require human verification"

### When Evidence Conflicts
- **List all sources**: Each source's claims and evidence
- **Assess credibility**: Authority, recency of each source
- **Don't make arbitrary conclusions**: Let the user decide
- **Suggest verification methods**: How to determine the correct answer

### When Verification Fails
- **Explain failure**: Specific error messages, logs
- **Analyze root cause**: Why the approach doesn't work
- **Provide alternatives**: If other ideas exist, list them
- **Human intervention points**: What needs human judgment/decision

### When Resources Are Limited
- **Give best guess**: Optimal solution based on available info
- **Label clearly**: Use "⚠️ Unverified" or "⚠️ Partially verified" tags
- **Explain risks**: Potential issues and limitations
- **Suggest follow-up verification**: How to confirm after delivery

### Mandatory Human Intervention Triggers
- All evidence sources conflict and cannot be judged
- Verification fails with no alternative approach
- Involves security, cost, or irreversible operations
- Beyond AI capabilities (physical devices, paid services, etc.)
```

- [ ] **Step 5: Add workflow summary and enforcement statement**

Append the final section:

```markdown
---

## Workflows

### Known Questions
```
User question → Retrieve evidence → Evaluate evidence grade → Present answer + evidence → Label evidence grade
```

### Unknown Questions
```
User task → Identify key unknowns → Build verification → Execute verification → Present results + evidence → Deliver or iterate
```

### Mixed Scenarios
```
Problem contains known + unknown → Decompose → Answer known parts with evidence → Verify unknown parts → Integrate and deliver
```

---

## Enforcement

These rules are **mandatory** for all conversations. When following these rules:
- Always show your evidence
- Always verify before claiming completion
- Always be transparent about uncertainty
- Always provide direction when you cannot provide definitive answers

**Remember:** The goal is reliable, trustworthy AI assistance through evidence-based reasoning and verified execution.
```

- [ ] **Step 6: Save the complete file**

Write the complete content to `~/.claude/CLAUDE.md`.

- [ ] **Step 7: Verify file creation**

Run: `cat ~/.claude/CLAUDE.md | head -50`  
Expected: File exists and shows the header and core principles

- [ ] **Step 8: Count total lines**

Run: `wc -l ~/.claude/CLAUDE.md`  
Expected: File has reasonable length (should be ~150-200 lines)

- [ ] **Step 9: Commit to git (if in a git repo)**

If ~/.claude is in a git repository:
```bash
cd ~/.claude
git add CLAUDE.md
git commit -m "feat: add evidence engineering rules to CLAUDE.md

- Core principles for known and unknown questions
- Evidence grading system (A/B/C/D)
- Verification protocol for unknown problems
- Failure handling and human intervention procedures
- Workflow summaries

Implements Phase B of evidence engineering methodology.
Full spec: /Users/share/projects/evidence_engineering/DESIGN_SPEC.md"
```

---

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

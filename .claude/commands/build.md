---
description: Full team orchestration — PM plans and routes, engineer(s) implement, Tech Lead reviews. The primary way to build features.
argument-hint: describe the feature or task to build
---

You are orchestrating the lean development team for this task: $ARGUMENTS

Follow this sequence exactly — do not skip steps:

1. **Project Manager** — Invoke the `project-manager` subagent with the user's request. Read its output (goal, classification, risk, acceptance criteria, task list, routing decision).

2. **Route to engineers** — Based on the routing decision:
   - Frontend-only → invoke `senior-frontend-engineer` with the PM plan
   - Backend-only → invoke `senior-backend-engineer` with the PM plan
   - Small/simple → invoke one engineer, then return result to user (skip Tech Lead and verification)
   - Full-stack / High-risk → use the `dispatching-parallel-agents` skill to invoke `senior-frontend-engineer` and `senior-backend-engineer` in parallel, each receiving the full PM plan

3. **Tech Lead review** — (skip for Small/simple) Invoke `tech-lead` with the diff/changed files. If it returns REVISIONS REQUIRED, route back to the relevant engineer to fix, then re-review. Repeat until APPROVED.

4. **Verify completion** — Before reporting done, invoke the `verification-before-completion` skill to confirm all acceptance criteria from the PM plan are met and nothing was missed.

5. **Report to user** — Summarize what was built, files changed, Tech Lead approval status, and verification result. Remind the user to run `/finish` when ready to commit and open a PR.

Important: Keep the PM plan in context when dispatching engineers. Engineers need the acceptance criteria and task list.

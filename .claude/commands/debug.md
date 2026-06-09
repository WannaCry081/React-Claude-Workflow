---
description: Systematic debug — reproduce, isolate, root-cause, apply minimal fix, verify. No shotgun changes.
argument-hint: describe the bug, error message, or unexpected behavior
---

Debug this issue systematically: $ARGUMENTS

Follow these steps in order — do not skip to a fix before completing the earlier steps:

1. **Reproduce** — Identify the exact condition that triggers the issue. Read the relevant files and trace the code path.
2. **Isolate** — Narrow to the smallest failing unit (function, component, query, etc.).
3. **Root cause** — State the root cause clearly before proposing any fix. If uncertain, list hypotheses ranked by likelihood.
4. **Minimal fix** — Apply the smallest code change that resolves the root cause without unrelated changes.
5. **Verify** — Run `pnpm typecheck && pnpm lint && pnpm build`. If tests exist for the affected code, run them.

Rules:
- Never apply multiple speculative fixes at once
- If the root cause is unclear after isolation, ask the user one targeted question before fixing
- State what the bug was and why the fix works at the end

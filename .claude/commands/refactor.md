---
description: Behavior-preserving cleanup — simplify, deduplicate, improve naming. Quality gates must stay green.
argument-hint: file path or area to refactor (e.g. "src/lib/auth.ts" or "the UserCard component")
---

Refactor: $ARGUMENTS

Rules — non-negotiable:
- **Behavior must not change.** If behavior changes, it is not a refactor.
- Run `pnpm typecheck && pnpm lint && pnpm build` before starting — record the baseline.
- Apply changes: simplify logic, remove duplication, improve naming, reduce nesting, extract reusable utilities.
- Run the same commands after — output must be identical to baseline.
- If tests exist for the target, run them before and after; they must pass both times.

Do not:
- Add new features or fix bugs (open a separate task for that)
- Change public APIs or exported types without explicit instruction
- Refactor files not listed in $ARGUMENTS

End with a summary of what changed and confirmation that gates passed.

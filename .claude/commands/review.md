---
description: Tech Lead reviews current diff or named files against the adaptive quality gate (typecheck + lint + build; tests + security for high-risk work).
argument-hint: optional — file path(s) or description of what to review (defaults to current git diff)
---

Run a Tech Lead review on: $ARGUMENTS

Invoke the `tech-lead` subagent. Instructions for the Tech Lead:
- If no target is specified, review the current working tree diff (`git diff HEAD` or unstaged changes).
- If file paths are provided, review those files.
- Run the adaptive gate commands (pnpm typecheck, pnpm lint, pnpm build — and pnpm test if high-risk).
- Return either ✅ APPROVED or ❌ REVISIONS REQUIRED with a concrete, file-specific revision list.

Return the Tech Lead's full output to the user without summarizing.

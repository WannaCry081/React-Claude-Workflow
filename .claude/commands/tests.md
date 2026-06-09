---
description: Write tests for existing code — unit/integration with Vitest + RTL, or e2e with Playwright.
argument-hint: what to test (file path, component name, or feature description)
---

Write tests for: $ARGUMENTS

Determine the appropriate test type:
- **Unit / integration** (logic, hooks, components) → Vitest + React Testing Library
- **End-to-end** (user flows, page interactions) → Playwright

Instructions:
- Read the target file(s) before writing tests — understand the actual behavior, don't test implementation details
- Cover: happy path, edge cases, and error states
- For React components: test user interactions and rendered output, not internal state
- For API routes/actions: test valid input, invalid input (Zod rejection), and auth failure
- Run `pnpm test` (or `pnpm playwright test` for e2e) — all new tests must pass
- Do not modify source files — tests only

Return the test file path(s) and a summary of what's covered.

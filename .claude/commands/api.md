---
description: Senior Backend Engineer builds an API route or server action with Zod validation, auth guard, and typed error handling.
argument-hint: endpoint description (e.g. "POST /api/waitlist — accepts email, inserts into Supabase")
---

Build an API route or server action: $ARGUMENTS

Invoke the `senior-backend-engineer` subagent with this task. Instructions:
- Validate all inputs with a Zod schema at the very top — reject before any business logic
- Check authentication/session before any data mutation
- Use parameterized queries (no SQL string interpolation)
- Return typed success and error responses (no untyped `any`, no silent error swallows)
- Follow the pattern of existing routes in this project (read them first)
- Run `pnpm typecheck && pnpm lint` before declaring done

Return the route/action file path, the Zod schema used, and the response shape.

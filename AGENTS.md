# AGENTS.md — Coding Standards, Conventions & Architecture

This is the single source of truth for how code is written in this project.
`CLAUDE.md` imports this file via `@AGENTS.md` so every agent and command
inherits these rules automatically.

---

## Architecture

**Runtime:** <!-- e.g. Next.js App Router 15+ / TanStack Start / Vite + React -->
**Package manager:** pnpm
**Styling:** Tailwind CSS + shadcn/ui
**State:** TanStack Query (server) · Zustand (client) · React Context (scoped UI)
**Validation:** Zod at every system boundary (API input, form data, env vars)
**Testing:** Vitest + React Testing Library · Playwright (e2e)
**Database/Auth:** <!-- e.g. Supabase / Prisma + PlanetScale / Drizzle -->

---

## File & Folder Conventions

```
src/
├── app/           # Routes and page entry points
├── components/    # Shared UI — one component per file, named export
│   └── ui/        # shadcn/ui primitives (do not edit directly)
├── lib/           # Pure utilities and helpers, no side effects
├── hooks/         # Custom React hooks (use* prefix)
├── server/        # Server actions and API route handlers
├── stores/        # Zustand stores (one slice per file)
└── types/         # Shared TypeScript types and Zod schemas
```

- File names: `kebab-case.tsx` for components, `kebab-case.ts` for everything else
- Component names: `PascalCase`, always named exports (no default exports)
- Hook names: must start with `use`
- Constants: `SCREAMING_SNAKE_CASE` in a co-located `constants.ts`

---

## TypeScript

- Strict mode on — no `any`, no `as` casts without a comment explaining why
- Prefer `type` over `interface` unless declaration merging is needed
- All async functions return explicit `Promise<T>`
- Zod schemas are the source of truth for types — derive with `z.infer<typeof Schema>`

---

## Components

- Props typed inline as `type Props = { ... }` above the component
- No prop drilling past two levels — lift to context or Zustand
- Accessibility first: semantic HTML, ARIA labels on interactive elements, keyboard navigation
- `cn()` (clsx + tailwind-merge) for conditional class names
- No inline styles — Tailwind utility classes only

---

## Data Fetching

- Server state via TanStack Query — one `useQuery` hook per resource
- Query keys in a co-located `queryKeys.ts` constant file
- Mutations use `useMutation` with `onSuccess` cache invalidation
- Never fetch in `useEffect` — use TanStack Query or server components

---

## API Routes / Server Actions

- Input validated with Zod before any business logic runs
- Auth checked before any data access
- Parameterized queries only — no string interpolation in SQL
- Return typed responses: `{ data: T } | { error: string }`

---

## Error Handling

- Validate at system boundaries only (user input, external APIs)
- Use `Result`-style returns for expected errors, `throw` for unexpected ones
- Never swallow errors silently — log or surface them

---

## Testing

- Unit tests co-located: `component.test.tsx` next to `component.tsx`
- Test behaviour, not implementation — no testing internal state
- Mock at the network boundary only (msw), not individual modules
- E2e tests in `e2e/` via Playwright for critical user flows

---

## Git & Commits

- Branch naming: `feat/<slug>`, `fix/<slug>`, `chore/<slug>`
- Commit messages: Conventional Commits (`feat:`, `fix:`, `chore:`, `docs:`)
- One logical change per commit — squash noise before opening a PR
- PR description pulled from `docs/features/<n>-<title>.md` via `/finish`

# React Claude Workflow

A reusable Claude Code workflow for TypeScript/React projects. Drop it into any repo and get a structured AI development team — Project Manager, engineers, and a Tech Lead reviewer — wired up and ready to ship.

## Is this right for me?

This template is built for **solo developers or small teams** working on React/Next.js/TanStack projects who want Claude to act as a structured team rather than a single chat assistant. It covers the full development lifecycle — from planning a feature to opening a PR — with a lean set of agents and commands that stay out of your way.

If you want Claude to just answer questions, this is overkill. If you want Claude to plan, build, review, and ship alongside you — this is for you.

## How it works

Every task runs through a structured pipeline:

```
/plan  →  /build  →  /finish
```

**`/plan`** — You describe a feature. The Project Manager agent breaks it down into a goal, risk classification, acceptance criteria, and a file-level task list. The output is saved to `docs/features/` so the team has a written record.

**`/build`** — The orchestrator. It reads the PM's plan, routes to the right engineer(s), runs the Tech Lead review gate, verifies completion against acceptance criteria, then tells you to run `/finish`.

**`/finish`** — Runs final quality gates, ensures everything is committed cleanly, and opens a PR. The PR description is pulled from the plan file automatically.

### What happens inside `/build`

```
PM classifies the task
        │
        ├── Frontend-only   →  Frontend Engineer  →  Tech Lead
        ├── Backend-only    →  Backend Engineer   →  Tech Lead
        ├── Small/simple    →  one Engineer       →  done (Tech Lead skipped)
        └── Full-stack      →  FE + BE in parallel  →  Tech Lead  →  Verify
```

The Tech Lead runs an **adaptive gate** — not everything needs tests:

| Work type                      | Gate                                             |
| ------------------------------ | ------------------------------------------------ |
| UI / low-risk                  | typecheck + lint + build                         |
| Auth / payments / DB mutations | + tests + security checklist + your confirmation |

## How to use it

### Build a feature end to end

```
/plan add a dark mode toggle to the navbar
```

→ Creates `docs/features/001-dark-mode-toggle.md` with the plan

```
/build add a dark mode toggle to the navbar
```

→ PM reads the codebase, classifies as frontend/low-risk → Frontend Engineer builds → Tech Lead runs typecheck + lint + build → Verification confirms acceptance criteria met

```
/finish
```

→ Final gates pass → clean commit → PR opened with plan as description

### Use individual commands

```
/component PricingCard with 3 tiers, highlight the Pro plan
```

→ Frontend Engineer builds directly — shadcn Card base, Tailwind, ARIA

```
/api POST /api/waitlist — accepts email, inserts into Supabase
```

→ Backend Engineer builds — Zod schema first, auth check, parameterized query, typed response

```
/debug the auth token isn't being cleared on sign out
```

→ Reproduce → isolate → root-cause → minimal fix → verify gates pass

```
/review
```

→ Tech Lead reviews current diff, returns ✅ APPROVED or ❌ with a file-specific revision list

```
/refactor src/lib/auth.ts
```

→ Baseline gates → cleanup → same gates after — behavior unchanged

```
/tests src/components/PricingCard.tsx
```

→ Vitest + RTL tests written, source files untouched

## The Team

| Agent                        | Model  | Role                                                              |
| ---------------------------- | ------ | ----------------------------------------------------------------- |
| **Project Manager**          | Opus   | Plans, classifies risk, routes to the right engineer(s)           |
| **Senior Frontend Engineer** | Sonnet | React, Tailwind + shadcn/ui, hooks, state, a11y                   |
| **Senior Backend Engineer**  | Sonnet | API routes, server actions, Zod, auth, DB                         |
| **Tech Lead**                | Opus   | Adaptive code review — pragmatic for UI, strict for auth/payments |

## Commands

| Command              | What it does                                               |
| -------------------- | ---------------------------------------------------------- |
| `/plan <request>`    | PM produces a plan + saves to `docs/features/` — no code   |
| `/build <request>`   | Full orchestration — PM → engineer(s) → Tech Lead → verify |
| `/finish`            | Final gates + clean commit + open PR                       |
| `/review`            | Tech Lead reviews current diff against the quality gate    |
| `/component <desc>`  | Build a React/shadcn component with a11y                   |
| `/api <desc>`        | Build an API route or server action with Zod + auth        |
| `/debug <issue>`     | Reproduce → isolate → root-cause → minimal fix → verify    |
| `/refactor <target>` | Behavior-preserving cleanup, gates must stay green         |
| `/tests <target>`    | Write Vitest + RTL or Playwright tests                     |

## MCP Servers

| Server       | Purpose                                                                   |
| ------------ | ------------------------------------------------------------------------- |
| `filesystem` | Scoped file operations within the project                                 |
| `playwright` | Browser automation and UI verification                                    |
| `context7`   | Live library docs — React, Next.js, Tailwind, etc.                        |
| `github`     | PR and issue operations — needs `GITHUB_TOKEN`                            |
| `supabase`   | Database queries — needs `SUPABASE_ACCESS_TOKEN` + `SUPABASE_PROJECT_REF` |

---

## One source of truth

All coding standards, conventions, and architecture decisions live in **`AGENTS.md`**.
`CLAUDE.md` imports it via `@AGENTS.md` — every agent and command inherits the rules
from that single file automatically.

```
AGENTS.md          ← your coding standards, conventions, architecture
   ↑
CLAUDE.md          ← @AGENTS.md (one line — pulls everything in)
   ↑
agents/ commands/  ← inherit all rules without repetition
```

**When you adopt this template:** fill in `AGENTS.md` once for your project. You never
need to repeat conventions in individual agent files or command prompts.

## Installation

### 1. Clone the repo

```bash
git clone https://github.com/your-username/react-claude-workflow
cd react-claude-workflow
```

### 2. Run the installer

The installer prompts for a project name, renames the directory, and removes template-only files so you're left with a clean starting point.

```bash
make install
```

Or run the script directly if you don't have `make`:

```bash
bash install.sh
```

### 3. Fill in `AGENTS.md`

This is your one source of truth. Replace the placeholders with your project's:

- Runtime (`Next.js App Router` / `TanStack Start` / `Vite/React` / etc.)
- Database and auth stack
- Any conventions specific to your codebase

### 4. Fill in `CLAUDE.md`

`CLAUDE.md` already contains `@AGENTS.md` — that single line pulls in all your
standards. Add only project-specific context that doesn't belong in `AGENTS.md`
(e.g. current sprint focus, known gotchas).

### 5. Set environment variables

```bash
cp .env.example .env.local
```

Fill in tokens for the MCP servers you use:

```
GITHUB_TOKEN=ghp_...
SUPABASE_ACCESS_TOKEN=sbp_...
SUPABASE_PROJECT_REF=your_project_ref
```

### 6. Ensure pnpm scripts exist

```json
{
  "scripts": {
    "typecheck": "tsc --noEmit",
    "lint": "eslint .",
    "build": "...",
    "test": "vitest run"
  }
}
```

### 7. Open in Claude Code

Reload Claude Code in the project directory. Agents and commands load automatically.

Verify with:

```
/plan add a settings page
```

## What's inside

```
react-claude-workflow/
├── AGENTS.md                        # ← one source of truth: standards, conventions, architecture
├── CLAUDE.md                        # @AGENTS.md + project-specific context
├── .mcp.json                        # MCP server config
├── .env.example                     # Token placeholders
└── .claude/
    ├── settings.json                # Tool permissions
    ├── agents/
    │   ├── project-manager.md
    │   ├── senior-frontend-engineer.md
    │   ├── senior-backend-engineer.md
    │   └── tech-lead.md
    └── commands/
        ├── build.md
        ├── plan.md
        ├── finish.md
        ├── review.md
        ├── debug.md
        ├── component.md
        ├── api.md
        ├── refactor.md
        └── tests.md
```

## Stack defaults

- **Frameworks:** Next.js App Router 16+, TanStack Start, Vite/React
- **Package manager:** pnpm
- **Styling:** Tailwind CSS + shadcn/ui (escalates to aceternity / originui / magic ui / framer-motion)
- **State:** TanStack Query + Zustand + React Context
- **Validation:** Zod at all input boundaries
- **Testing:** Vitest + React Testing Library · Playwright (e2e)

## Reusing across projects

Keep this folder as your master template. When starting a new project:

```bash
cp -r claude-team-template/. new-project/
cd new-project
# fill in CLAUDE.md, set .env.local, run codegraph build
```

Update the template when you improve an agent or command so future projects benefit.

## License

[MIT](./LICENSE)

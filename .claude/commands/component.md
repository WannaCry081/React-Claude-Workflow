---
description: Senior Frontend Engineer builds a React/shadcn component with accessibility, Tailwind styling, and proper TypeScript types.
argument-hint: component name and description (e.g. "PricingCard with 3 tiers and a highlighted plan")
---

Build a React component: $ARGUMENTS

Invoke the `senior-frontend-engineer` subagent with this task. Instructions:
- Use shadcn/ui primitives as the base where applicable (Card, Button, Badge, etc.)
- Escalate to aceternity / originui / magic ui / framer-motion if richer animation or style is requested
- Apply Tailwind for all custom styling — no inline styles
- Export named + default; include a TypeScript props interface
- Accessibility: semantic HTML, ARIA labels, keyboard navigation, focus management
- Run `pnpm typecheck && pnpm lint` before declaring done
- If Playwright is available, navigate to the component's route and take a snapshot

Return the component file path and any usage example.

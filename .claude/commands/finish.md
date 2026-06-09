---
description: Wraps up a completed feature — final checks, clean commit, and opens a PR using the finishing-a-development-branch skill.
argument-hint: optional — branch name or feature description (defaults to current branch)
---

The feature is built and reviewed. Now finish the branch: $ARGUMENTS

Invoke the `finishing-a-development-branch` skill to:
- Run final quality gates (`pnpm typecheck && pnpm lint && pnpm build`)
- Confirm all changes are committed cleanly
- Open a pull request with a clear title and summary

Use the plan file in `docs/features/` for this feature (if one exists) to populate the PR description — acceptance criteria and task list map directly to the PR body.

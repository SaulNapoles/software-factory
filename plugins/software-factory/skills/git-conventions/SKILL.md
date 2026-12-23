---
name: git-conventions
description: Git branching, Conventional Commits, PR and versioning conventions used by all factory agents. Use when committing, branching, opening PRs or cutting releases.
disable-model-invocation: true
---

# Git conventions

- **Branches**: `main` always releasable; short-lived `feat/…`, `fix/…`, `chore/…`, `docs/…` branches; one task = one branch/PR. Parallel agents work in separate worktrees/branches.
- **Commits**: [Conventional Commits](https://www.conventionalcommits.org): `type(scope): imperative summary` (≤72 chars). Types: feat, fix, perf, refactor, test, docs, build, ci, chore, revert. Body explains *why*; footer `BREAKING CHANGE:` when applicable. Commits are small and compile/test green.
- **PRs**: title = commit style; description: what/why, how verified (commands + results), screenshots for UI, risks/rollback, linked task/story ids (US-xxx), checklist from `definition-of-done`. Keep under ~400 changed lines when possible.
- **Never** force-push shared branches, rewrite published history, commit secrets/`.env`/keystores/large binaries, or push directly to `main` without approval.
- **Versioning**: SemVer for libraries/APIs/desktop; mobile = marketing version (SemVer) + monotonically increasing build number. Tags `vX.Y.Z`. Changelog (Keep a Changelog) generated from commits.
- **Reviews**: independent `code-reviewer` before merge; squash-merge to keep `main` linear unless the history is meaningful.
- **Hooks**: formatter on write is automatic; keep local hooks fast.

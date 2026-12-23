---
name: init
description: Bootstrap the .factory/ workspace and project CLAUDE.md in the current repository so the software factory can run here.
argument-hint: "[project name] [--mode client|personal]"
disable-model-invocation: true
---

Initialize the Software Factory in the current project. Arguments: `$ARGUMENTS`

1. Confirm the working directory is the intended project root. If it is not a git repository, tell the user and offer `git init` (do it only if they agree).
2. Create `.factory/` with: `STATE.md` (format in `${CLAUDE_PLUGIN_ROOT}/skills/handoff-protocol/SKILL.md`), `00-intake.md` (empty template: goal, users, platforms, constraints, budget/time, mode, assumptions), `backlog.md`, and folders `adr/ design/ reports/ reviews/ incidents/ proposal/ logs/`.
3. Set mode from arguments (`client` or `personal`; default `personal`) in STATE.md. Phase = 0 Intake, no gates approved.
4. Append `.factory/logs/` to `.gitignore` (create if missing). Create `.factory/07-security/` with `exceptions.md` (empty table: finding, reason, compensating control, owner, expiry).
5. **DevSecOps starter**: recommend it only for projects with a server, accounts or a public release; otherwise mention it in one line. Offer to copy the templates from `${CLAUDE_PLUGIN_ROOT}/templates/devsecops/` into the project (`.github/workflows/security.yml`, `.github/dependabot.yml`, `.pre-commit-config.yaml`, `.gitleaks.toml`, `SECURITY.md`). Copy only with the user's agreement, never overwrite existing files, and remind them to pin action SHAs/image digests and adjust ecosystems.
6. If no project `CLAUDE.md` exists, create one with: project name and purpose (placeholder), build/test/lint commands (fill in only what you can detect from the repo, never guess), conventions pointer (`.factory/04-architecture.md`, ADRs), the rule "one agent by default; launch more only with the user's approval; respect gates G1–G3", and security rules (no secrets, `.env.example` only, never bypass pipeline security gates, security requirements SEC/PRIV are acceptance criteria).
7. Report what was created and the next command: `/software-factory:new-project <idea>` (new product), `/software-factory:audit-project` (existing codebase) `/software-factory:ship-feature <feature>` or `/software-factory:security-audit`.

Do not overwrite existing files; show a diff-style summary instead and ask.

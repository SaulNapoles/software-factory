---
name: audit-project
description: Review an existing codebase in one pass and rank what to fix first. One agent by default; --team for a full audit with specialists.
argument-hint: "[focus areas] [--team]"
disable-model-invocation: true
---

> **One agent by default.** Do the work yourself in this session. The roles named below are areas to cover, not agents to launch. Launch several only if the arguments include `--team` or the user agrees after you name each agent, what it adds, and that each one spends its own usage. Never swap in general-purpose agents to get around this.
> Skills in backticks are files: read `${CLAUDE_PLUGIN_ROOT}/skills/<name>/SKILL.md` only when a step needs one. Role details: `${CLAUDE_PLUGIN_ROOT}/agents/<name>.md`.

Audit the current repository. Arguments: `$ARGUMENTS`

1. **Inventory (a few commands, not a full read):** languages, framework versions, size, build/test/CI status, dependency health, where data is stored, and whether it has a server, accounts, payments or personal data.
2. **Choose the scope from the inventory and state it in two lines.** Skip an area when nothing in the project needs it, and say why in one line:
   | Area | Only when |
   |---|---|
   | Correctness of the riskiest code (saving data, money, core interaction) | always |
   | Dependencies and secrets in git history | always, with the scanners already installed |
   | Tests: what the main flows lack | always |
   | Architecture recovery | many modules, or the user asks |
   | Threat model, authorization, API security | server, accounts, payments or uploads |
   | Privacy inventory | personal data leaves the device or is collected |
   | CI/CD, infrastructure | it exists or is about to |
3. **One pass, one writer.** Read the risky code once and check every chosen area on that same read. Run build and tests once. Reproduce a finding before calling it confirmed.
4. **One output:** `.factory/audit.md`, at most 150 lines: scope and what was skipped, up to 10 findings ranked by user impact (steps, `file:line`, fix, confirmed or plausible), quick wins, and what could not be run. No extra reports, diagrams or 30/60/90 plans unless asked.
5. Do not change code. If a live secret is found, tell the user immediately to rotate it.
6. Finish with the 3 findings to fix first and a ready-to-paste prompt that fixes only those.

**With `--team`:** list the agents that the table justifies (`appsec-engineer`, `qa-engineer`, `code-reviewer`, `solution-architect`, `security-architect`, `privacy-engineer`, `devsecops-engineer`), get the user's yes, and give each one a separate area so no two read for the same thing. Each returns findings to you; you alone write `.factory/audit.md`.

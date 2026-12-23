---
name: review
description: Independent review of a diff, branch or PR with one verdict. One reviewer by default; --team for sensitive changes.
argument-hint: "[base..head | PR number | path] [--team]"
disable-model-invocation: true
---

> **One agent by default.** Do the work yourself in this session. The roles named below are areas to cover, not agents to launch. Launch several only if the arguments include `--team` or the user agrees after you name each agent, what it adds, and that each one spends its own usage. Never swap in general-purpose agents to get around this.
> Skills in backticks are files: read `${CLAUDE_PLUGIN_ROOT}/skills/<name>/SKILL.md` only when a step needs one. Role details: `${CLAUDE_PLUGIN_ROOT}/agents/<name>.md`.

Review target: `$ARGUMENTS` (default: current branch vs `main`).

1. Determine the diff (`git diff` against the base, or `gh pr diff` for a PR number if `gh` is authenticated).
2. Launch **one** `code-reviewer` with the diff location and the acceptance criteria. Its fresh context is the point: it did not write the code. Ask it to cover correctness, security of the change, missing tests and, only if touched, personal data, CI and dependencies. If you did not write this diff in the current session, review it yourself instead.
3. Verify its Critical/High findings before reporting them. One verdict (`APPROVE` | `APPROVE-WITH-NITS` | `CHANGES-REQUESTED`), the three highest-impact fixes first. A confirmed Critical/High security finding forces `CHANGES-REQUESTED`.
4. Write to `.factory/reviews/<id>.md` only if the project uses `.factory/`. Do not edit code or post PR comments unless the user asks.

**With `--team`:** add `appsec-engineer` for auth, data, payments, permissions or uploads; `qa-engineer` for test adequacy; `privacy-engineer` for personal data or third-party SDKs; `devsecops-engineer` for CI, IaC or dependencies. Give each a separate area and de-duplicate.

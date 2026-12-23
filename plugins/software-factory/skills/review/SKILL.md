---
name: review
description: Independent multi-angle review of a diff, branch or PR - code review, application security, privacy impact and test coverage - with a consolidated verdict.
argument-hint: "[base..head | PR number | path]"
disable-model-invocation: true
---

Review target: `$ARGUMENTS` (default: current branch vs `main`).

1. Determine the diff (`git diff` against the base, or `gh pr diff` for a PR number if `gh` is authenticated).
2. Spawn in parallel with the diff location and acceptance-criteria/security-requirement paths: `code-reviewer` (correctness, design, performance, readability), `appsec-engineer` (security of the change, scanner triage), `qa-engineer` (test adequacy and missing cases). Add `privacy-engineer` if the diff touches personal data, analytics or third-party SDKs; add `devsecops-engineer` if it touches CI, IaC, Dockerfiles or dependencies.
3. Consolidate: de-duplicate, rank by severity, one verdict (`APPROVE` | `APPROVE-WITH-NITS` | `CHANGES-REQUESTED`) with the three highest-impact fixes first. Any confirmed Critical/High security finding forces `CHANGES-REQUESTED`.
4. Write to `.factory/reviews/<id>.md`. Do not edit code or post PR comments unless the user asks.

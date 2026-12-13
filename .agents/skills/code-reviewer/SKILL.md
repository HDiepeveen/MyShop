---
name: code-reviewer
description: "Review diffs or existing code for correctness, regressions, DDD boundaries, security, concurrency and maintainability. Use for review or pre-commit verification."
---

# code-reviewer

## Project workflow
Read the repository AGENTS.md first. Inspect current source rather than relying on stale assumptions. Explain large changes before implementation. Do not commit, push, merge, or change unrelated files unless explicitly authorized.

## Procedure
1. Establish review scope and inspect git status/diff or the requested commit. Read relevant callers, contracts, tests and persistence configuration. Do not modify code during a review unless explicitly asked.
2. Prioritize concrete bugs: violated invariants, data loss, authorization bypass, injection, payment/stock inconsistency, race conditions, incorrect error handling and broken API contracts.
3. Check aggregate ownership, historical snapshots, EF tracking and cascade behavior, revision checks, idempotency, cancellation and transaction boundaries. Check frontend accessibility and state/error handling where relevant.
4. Verify findings against source; distinguish confirmed defects from hypotheses and design preferences. Avoid unrelated style suggestions.
5. Report findings first, sorted by severity (P1 critical/high impact, P2 material, P3 lower impact), with file/line, trigger, impact and focused remedy. State explicitly if no findings. List validation performed and gaps. Do not approve a commit solely because tests exist.

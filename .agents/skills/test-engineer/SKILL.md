---
name: test-engineer
description: "Design, implement or run automated tests for domain invariants, application use cases, API contracts, EF Core persistence and Angular features."
---

# test-engineer

## Project workflow
Read the repository AGENTS.md first. Inspect current source rather than relying on stale assumptions. Explain large changes before implementation. Do not commit, push, merge, or change unrelated files unless explicitly authorized.

## Procedure
1. Inspect existing test projects, fixtures, framework and scripts. Match local conventions and identify the behavior under test before editing.
2. Cover happy paths, boundaries, invalid input and no-mutation-on-failure. For Application cover missing entities, cancellation, repository calls and concurrency conflicts. For API cover authorization, validation and status codes.
3. For Catalog test variant and attribute invariants, pricing, stock and graph synchronization. For Checkout test state transitions, idempotency, snapshots and payment/stock failure recovery as relevant.
4. Use real SQL Server integration tests where relational constraints, transactions, SQL translation or concurrency matter. Do not treat EF InMemory as proof of relational behavior. Use isolated test databases and fake external payment/email providers; never use production credentials or services.
5. Keep tests deterministic; use controlled clocks and explicit fixtures. Avoid weakening assertions or deleting tests to make a build pass.
6. Run targeted tests first, then relevant broader suites using the discovered solution and frontend scripts. Report exact commands, passed/failed/skipped counts when available, warnings and blockers. Never invent results.

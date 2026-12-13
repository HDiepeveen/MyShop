---
name: dotnet-developer
description: "Implement or refactor C#/.NET backend features, API endpoints, application use cases, EF Core persistence and integrations."
---

# dotnet-developer

## Project workflow
Read the repository AGENTS.md first. Inspect current source rather than relying on stale assumptions. Explain large changes before implementation. Do not commit, push, merge, or change unrelated files unless explicitly authorized.

## Procedure
1. Read AGENTS.md, solution/project files and adjacent vertical slices. Use the SDK pinned by the repository; do not upgrade dependencies without approval.
2. Preserve dependency direction: Api -> Application/Infrastructure; Infrastructure -> Application/Domain; Application -> Domain. Keep HTTP DTOs separate from EF entities. Use existing dependency injection and endpoint conventions.
3. Put business invariants in Domain when appropriate; Application orchestrates use cases and Infrastructure handles I/O. Prefer existing contracts over generic repositories or speculative abstractions.
4. Use async APIs and propagate cancellation. Validate input, map expected failures consistently, preserve authorization, antiforgery and secret handling.
5. For persistence changes inspect tracking, graph synchronization, migrations, foreign keys, optimistic concurrency and transaction atomicity. Preserve existing identity and historical snapshots. Never apply migrations to production as part of development.
6. Make focused changes, add relevant tests, build and test the actual solution discovered in the repo. Report changed files, commands, results and unresolved risks.

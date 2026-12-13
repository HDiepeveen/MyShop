---
name: ddd-architect
description: "Design or review domain models, aggregate boundaries, invariants, bounded contexts and transaction boundaries. Use for domain changes and architecture decisions."
---

# ddd-architect

## Project workflow
Read the repository AGENTS.md first. Inspect current source rather than relying on stale assumptions. Explain large changes before implementation. Do not commit, push, merge, or change unrelated files unless explicitly authorized.

## Procedure
1. Inspect the actual Domain, Application contracts, persistence mappings and relevant tests. Separate current implementation from proposals.
2. Identify business language, identity, lifecycle, invariants and consistency boundaries. Do not require an aggregate per functional module or table.
3. Keep Domain independent of EF Core, HTTP, Identity and payment providers. Prefer immutable value objects, typed IDs and behavior on aggregate roots; reference other aggregates by identity.
4. In Catalog, inspect Product, ProductType and Category; preserve variant, attribute, price and stock invariants. In Checkout, inspect Order and the existing status operations before proposing lifecycle changes.
5. For cross-aggregate rules, specify orchestration, transaction scope, concurrency and failure recovery. Preserve historical order and invoice snapshots. Do not introduce events, CQRS infrastructure or new contexts without a concrete reason.
6. Deliver a proposed model, invariant ownership matrix, relationship cardinalities, migration implications and test scenarios. For review-only requests, do not edit files.

---
name: angular-developer
description: "Implement or review Angular and TypeScript UI features, forms, routing, state, API integration and accessibility."
---

# angular-developer

## Project workflow
Read the repository AGENTS.md first. Inspect current source rather than relying on stale assumptions. Explain large changes before implementation. Do not commit, push, merge, or change unrelated files unless explicitly authorized.

## Procedure
1. Locate the frontend workspace, package.json, lockfile, Angular configuration and nearby features. Follow pinned Node and package-manager versions; use existing scripts and conventions.
2. Organize by feature, use standalone components and strict typing. Prefer existing signals, RxJS or store patterns; do not introduce NgRx or another dependency without a concrete need.
3. Keep API contracts typed and aligned with backend DTOs. Handle loading, empty, error and success states; preserve pagination, filtering and cancellation behavior.
4. Preserve authentication, authorization-aware navigation and XSRF behavior. Never treat client-side permission checks as server-side security. Do not expose secrets or bypass sanitization.
5. Use semantic HTML, labels, keyboard navigation, visible focus, accessible validation and responsive layouts. Preserve existing localization and styling conventions.
6. Add focused tests and run available lint, test and build scripts. Report unavailable tooling or checks honestly; do not claim browser validation unless performed.

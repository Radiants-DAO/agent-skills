---
name: rad-debug
description: Debug Radiants, RDNA, and RadOS bugs with evidence-first triage, reproduction, isolation, smallest credible fixes, and focused verification. Use for failing tests, broken UI, unexpected shell behavior, package integration issues, or repeated debugging loops in Rad projects.
---

# Rad Debug

Use this skill for Radiants/RDNA/RadOS bugs, failing tests, broken UI, unexpected behavior, and integration issues.

## Workflow

1. Classify the failure: test, type/build, runtime, visual, package export, state, routing, or deployment.
2. Gather evidence before proposing fixes: command output, route, viewport, source pointers, changed files, and reproduction steps.
3. Reproduce with the smallest command or route that shows the failure.
4. Isolate likely causes by reading nearby implementation, tests, package exports, and recent diffs.
5. Make the smallest credible fix that preserves public APIs and repo conventions.
6. Verify with the focused command first, then broaden when shared contracts changed.
7. Track eliminated hypotheses if the bug loops.

## Rad-Specific Checks

- Catalog-driven RadOS apps: verify `APP_CATALOG`, hash routes, window sizing, and mobile topmost-app behavior.
- Radiants components: verify imports from `@rdna/radiants/components/core` and icon runtime imports.
- RDNA packages: check package exports, generated barrels, CSS token imports, and lockfile changes.
- UI state: check Zustand slice boundaries, persisted preferences, and app-local state ownership.
- Visual bugs: use `rad-visual-qa` or real screenshots before claiming fixed visual behavior.

## Guardrails

- Do not rewrite architecture to fix a narrow bug.
- Do not hide failures by weakening tests unless the assertion is demonstrably wrong.
- Do not treat a passing build as proof of visual correctness after a visible UI change.


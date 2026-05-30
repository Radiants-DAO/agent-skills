---
name: rados-app-authoring
description: Build or modify RadOS apps through APP_CATALOG, AppWindow wrappers, hash routes, Zustand slices, ambient components, mobile fullscreen behavior, and focused tests. Use when creating RadOS apps or changing RadOS desktop-OS UI surfaces.
---

# RadOS App Authoring

Use this skill when implementing a new RadOS app or changing an existing RadOS app surface. RadOS is a desktop-OS UI; apps should fit the catalog, window shell, mobile fullscreen path, and Radiants component system.

## Workflow

1. Read `AGENTS.md`, `SPEC.md`, and the app catalog before editing.
2. Traverse from `APP_CATALOG` to the app component, subtabs, ambient capability, tests, and hash routes.
3. Keep app identity catalog-driven: id, title, icon, sizing, menu placement, desktop visibility, and ambient components belong in the catalog.
4. Build app UI with Radiants primitives from `@rdna/radiants/components/core`.
5. Keep state in the repo's store pattern. For RadOS this usually means Zustand slices combined in `store/index.ts`.
6. Verify desktop window behavior and mobile topmost-app fullscreen behavior when the surface can open on mobile.
7. Add or update focused tests for the changed behavior.

## References

- `references/rados-map.md`: common RadOS paths and ownership boundaries.
- `references/app-checklist.md`: implementation and QA checklist.

## Guardrails

- Do not add one-off launcher, desktop-icon, or routing registries outside the app catalog unless explicitly requested.
- Do not bypass AppWindow conventions for app chrome, toolbar, or scroll regions.
- Do not change shared architecture, package exports, lockfiles, deployment, or unrelated apps as part of a narrow app task.
- Stop and ask for product direction if the requested behavior conflicts with catalog or shell conventions.


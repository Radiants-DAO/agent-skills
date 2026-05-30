---
name: radiants-authoring
description: Author Radiants and RDNA interfaces using @rdna/radiants components, semantic tokens, icon runtime, AppWindow patterns, stable layout regions, and focused tests. Use when building or modifying UI with Radiants, RadTools, RDNA, @rdna/radiants, or RadOS component surfaces.
---

# Radiants Authoring

Use this skill when creating or modifying UI built with the Radiants/RDNA package family. It keeps component imports, semantic tokens, layout stability, and verification aligned with the Radiants design system.

## Workflow

1. Inspect the local app or package first: component imports, existing wrappers, nearby tests, token names, and package exports.
2. Prefer primitives from `@rdna/radiants/components/core` over app-local reimplementations.
3. Import icons from `@rdna/radiants/icons/runtime` when the icon exists.
4. Use semantic tokens and established utilities before hardcoded colors, arbitrary radii, or one-off shadows.
5. Keep fixed-format panes stable with `min-h-0`, explicit overflow regions, aspect ratios, and predictable grid tracks.
6. Add focused tests for changed behavior, and run the smallest command that proves the change.
7. For visual changes, inspect a real running surface before claiming readiness.

## References

- `references/component-patterns.md`: imports, AppWindow, controls, overlays, and layout examples.
- `references/design-rules.md`: concise RDNA visual and interaction rules.
- `references/verification.md`: practical verification checklist.

## Guardrails

- Do not invent a parallel design system when Radiants primitives already cover the job.
- Do not replace implemented UI with generated mockups.
- Do not claim design parity from code inspection alone when the task changed visible UI.
- Keep public-package examples generic unless the active repo proves a more specific convention.


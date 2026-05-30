---
name: rad-design-system-qa
description: Run a Radiants/RDNA design-system consistency pass over UI code. Use to audit semantic tokens, Tailwind CSS v4 usage, hardcoded colors, spacing, typography, dark mode, z-index, icon sources, motion, viewport breakpoints, component metadata, and RadOS shell conventions.
---

# Rad Design System QA

Use this skill to review Radiants/RDNA/RadOS UI code for design-system drift and implementation quality.

## Three-Pass Review

1. **Tokens and theme:** check semantic color, spacing, typography, radius, shadow, dark-mode, and Tailwind v4 token usage.
2. **Components and behavior:** check Radiants primitive usage, icon runtime imports, focus states, disabled states, overlays, AppWindow patterns, and state boundaries.
3. **Evidence and gates:** check tests, screenshots, build commands, screenshot-bank entries, component metadata, and unresolved visual risk.

## What To Flag

- Hardcoded hex colors or arbitrary values where semantic tokens exist.
- App-local reimplementations of controls already provided by Radiants.
- Card nesting, unstable fixed-format regions, text overflow, or layout shifts.
- Viewport-specific hacks that break mobile or desktop window behavior.
- Z-index, pointer-events, or overlay choices that create focus or interaction traps.
- Missing focused tests after behavior or package contract changes.

## Compose With

- `rad-visual-qa` for browser evidence after visible UI changes.
- `rad-debug` when a design-system finding is tied to a failing command or reproducible bug.

## Guardrails

- Keep findings grounded in current source files and visible behavior.
- Separate required fixes from polish suggestions.
- Do not broaden into a redesign unless the user explicitly asks for one.


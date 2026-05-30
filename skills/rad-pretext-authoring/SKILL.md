---
name: rad-pretext-authoring
description: Build Radiants/RadOS text measurement and editorial layout features with @chenglou/pretext. Use for canvas-based text measurement, custom text rendering, rich editorial layouts, circular or polygon obstacles, drop caps, pull quotes, mixed inline styles, masonry prediction, and bubble shrinkwrap.
---

# Rad Pretext Authoring

Use this skill when a Radiants/RadOS feature needs deterministic text measurement, canvas-based layout, or rich editorial layout behavior with `@chenglou/pretext`.

## Core Workflow

1. Confirm the layout problem: height measurement, line extraction, custom rendering, obstacle wrapping, or editorial composition.
2. Wait for fonts before measuring. In browser code, use `document.fonts.ready` when available.
3. Cache prepared text. Do not re-prepare on every render.
4. Use `prepare()` and `layout()` for height-only measurement.
5. Use `prepareWithSegments()` when line text, mixed inline styling, or custom rendering is needed.
6. Keep CSS wrapping assumptions aligned with Pretext: normal word breaking, `overflow-wrap: break-word`, and predictable line breaking.
7. In Next/Turbopack projects, check whether `transpilePackages: ['@chenglou/pretext']` is required.

## Editorial Patterns

- Circle obstacles: compute blocked intervals with `sqrt(r*r - dy*dy)` per line; no polygon hull required.
- Polygon obstacles: extract or define hull points, transform them into layout space, then carve line slots.
- Mixed inline text: prepare each styled run separately and carry cursors across line breaks.
- Atomic chips and mentions: fit on the current line or wrap whole.
- Bubble shrinkwrap: binary-search width while preserving line count, then use max line width for tight sizing.
- Masonry prediction: measure content before placement and keep layout caches keyed by text, font, width, and style inputs.

## Guardrails

- Do not use DOM reflow measurement when the task needs deterministic canvas/pre-render layout.
- Do not measure before fonts are ready.
- Do not ignore font, width, or style changes in layout cache keys.
- Verify at representative content lengths, not only the happy-path copy.


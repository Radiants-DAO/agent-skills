---
name: p-component-import
description: >
  Import UI components from a project's DESIGN.md into Paper as a visual component library.
  Creates artboards for buttons, badges, cards, windows, and other reusable UI patterns with
  named layers for cloning. Generates component portion of node registry for /p-content.
  Companion to /p-brand-import (colors/typography) — run brand import first.
  Use when: "import components", "component library in Paper", "import buttons/cards/badges",
  "set up components in Paper". Requires Paper MCP (mcp__paper__*).
---

# Component Import

UI components from DESIGN.md → polished Paper artboard(s) with clonable, named layers.

## Scope

**Include:** Buttons (all variants and states), badges, cards, windows/panels, bevel borders, and any other component patterns documented in DESIGN.md.

**Exclude:** Colors, typography, logos, icons — those belong in `/p-brand-import`.

## Prerequisites

- **Paper MCP** (`mcp__paper__*`). If unavailable: "This skill requires Paper MCP."
- **DESIGN.md** with a components section. If none: suggest `/p-design-doc` first.
- **Brand artboards should exist** — run `/p-brand-import` first so the brand aesthetic is established. Read the existing brand artboards to match visual style.

## Pipeline

### Step 1: Extract Components

Read the project's DESIGN.md. Collect from the components section:

- **Buttons** — all variants (primary, secondary, outline, ghost, CTA) with states (default, hover, active)
- **Badges/Tags** — category badges with their colors
- **Cards** — standard, glass, or other variants
- **Windows/Panels** — app window shells, taskbars, panel layouts
- **Bevel borders** — outset/inset states (if a visual pattern, not just colors)
- **Other patterns** — any documented component with specific styling

For each component, extract: name, styles (colors, fonts, borders, shadows, gradients), states, sizes.

Present summary to user. Confirm before rendering.

### Step 2: Prepare

Read `references/paper-mcp.md` for Paper MCP patterns.

1. `get_basic_info` — check file, existing artboards (brand artboards should be present)
2. Read existing brand artboards to pick up the visual language (header style, accent colors, fonts)
3. `get_font_family_info` — verify component fonts are available
4. `create_artboard` — Components, **1600px wide**, brand dark bg (match existing brand artboards)

### Step 3: Render Components

Read `references/component-layout.md` for HTML patterns. Substitute project values from DESIGN.md.

Build one group per `write_html` call, using the `{PROJECT} DNA` header pattern from brand artboards:

1. **Header** — `{PROJECT} DNA` in display font + `COMPONENTS` in mono
2. **Buttons** — each variant in a row. Label each variant below with name and context. Render ACTUAL button styles (gradients, borders, colors), not descriptions.
3. **Badges** — horizontal row of all category/status badges with their branded colors and labels
4. **Cards** — show card variants side by side with sample content inside
5. **Window/Panel shells** — if the design system has them, render a full window with chrome
6. **Other patterns** — as found in DESIGN.md (render only what exists, skip what doesn't)

**Screenshot checkpoints** after groups 2, 4, and after final group. Fix before continuing.

### Step 4: Verify & Finish

1. Set artboard height to `fit-content`
2. Final screenshot — compare rendered component styles against DESIGN.md values
3. Check: do button colors, badge colors, card borders match source? Flag mismatches.
4. `finish_working_on_nodes`

### Step 5: Node Registry

`get_children` on the Components artboard. Map each component layer name → node ID.
Append to `~/.claude/skills/p-content/references/node-registry.md` under `## Components`.

Report: component count, variant count, registry path.

## Styling Rules

- **Match brand aesthetic** — use the same header pattern, section headers, accent colors, and fonts as the existing brand artboards. The component library should look like it belongs with the brand manual.
- **Actual rendering** — every component must be rendered with its REAL styles (colors, borders, gradients, shadows). Never describe a component in text when you can show it.
- **All states** — show default, hover, and active states for interactive components (buttons, bevel borders)
- **Named layers** — `layer-name` on EVERY component for cloning. Use descriptive names: `btn-primary-default`, `badge-launch`, `card-standard`, `app-window`
- **Variant labels** — small mono text below each component identifying the variant and context
- **1600px wide** — match brand artboard width
- **Generous spacing** — component groups need breathing room between them

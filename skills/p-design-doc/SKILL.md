---
name: p-design-doc
description: >
  Generate a DESIGN.md for a project by analyzing its CSS/token files and consolidating
  scattered design documentation. Follows the RDNA template pattern with color tiers,
  typography scales, component patterns, and social graphic templates. Use when the user
  says "create design doc", "generate DESIGN.md", "document design system",
  "write design spec", or when /p-brand-import or /p-content needs a DESIGN.md that
  doesn't exist yet.
---

# Design Doc Generator

Generate a canonical DESIGN.md for a project by analyzing its CSS/token sources.

## Prerequisites

- Project must have CSS files with design tokens (custom properties, theme config, etc.)

## Pipeline

### Step 1: Locate Token Sources

Search the project for token sources (run in parallel):
- `globals.css`, `variables.css`, `tokens.css`, `theme.css`
- `tailwind.config.*` (JS/TS)
- Any file with `--color-`, `--font-`, `--spacing-` custom properties
- Existing brainstorm/design docs that describe visual intent

Ask the user to confirm which files to analyze.

### Step 2: Analyze Tokens

Read each source file. Extract and categorize:

**Colors:**
- Brand primitives (raw hex values with variable names)
- Semantic aliases (surface, content, edge, action, status groupings)
- Opacity/alpha scales
- Gradient definitions

**Typography:**
- @font-face declarations (note local vs web fonts)
- Font family variables and their roles
- Type scale (sizes, weights, line-heights)
- Any special rendering rules (pixel fonts, etc.)

**Spacing:**
- Scale system (px, em, rem, Tailwind)
- Named tokens if they exist

**Components:**
- Button variants (classes, visual treatments)
- Card patterns
- Badge/tag styles
- Border systems (bevel, rounded, glass, etc.)
- Shadow/glow effects

**Motion:**
- Duration tokens
- Easing curves
- Animation keyframes

### Step 3: Check for Existing Documentation

Search for brainstorm docs, design decisions, README sections that describe:
- Design philosophy/intent
- Color rationale
- Component behavior rules
- Known footguns or constraints

Incorporate these into the DESIGN.md rather than losing them.

### Step 4: Generate DESIGN.md

Read `references/design-md-template.md` for the target structure.

Write the DESIGN.md at the project root (or user-specified path).

Follow these rules:
- Use RDNA normative language (MUST, SHOULD, MAY) for rules
- Two-tier color system: primitives (never in code) → semantic tokens (always in code)
- Include actual hex values and CSS variable names from the source
- Font table with family, weight, size, role columns
- Component section describes visual treatment, not implementation
- Social Graphic Templates section uses the project's actual fonts and tokens

### Step 5: Generate Social Graphic Templates

For the Part 3 templates section, customize the five standard templates using the project's:
- Display font for headlines
- Body font for text
- Accent colors for gradients and highlights
- Component names for clone references (badges, buttons, cards, windows)
- Surface colors for backgrounds

Each template must be concrete enough for /p-content to execute mechanically.

### Step 6: Review with User

Present the generated DESIGN.md structure:
- Section count and token counts per category
- Any gaps or assumptions made
- Social graphic template summary

Ask for approval before finalizing.

## Reference: RDNA Example

For a comprehensive example of this pattern, inspect the active project's
existing Radiants or RDNA `DESIGN.md` if one is present.

## Important Rules

- **Consolidate, don't invent** — document what exists in the codebase, don't create new tokens
- **Two-tier colors always** — never skip the primitive → semantic mapping
- **Templates use real tokens** — graphic templates must reference actual font families and color values
- **DESIGN.md is canonical** — when code and DESIGN.md conflict, DESIGN.md wins

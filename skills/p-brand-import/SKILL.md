---
name: p-brand-import
description: >
  Import full brand identity (colors, typography, logos, icons) into Paper as a polished visual
  brand manual. Creates artboards for Color Palette, Typography, and Brand Assets with large
  swatches, font specimens, logo/icon displays, and named layers. Generates node registry for
  /p-content. Does NOT import UI components or semantic tokens — use /p-component-import for
  those. Use when: "import brand", "brand manual", "import colors", "import typography",
  "set up brand in Paper", or user provides a DESIGN.md and wants it visualized.
  Requires Paper MCP (mcp__paper__*).
---

# Brand Import

Full brand identity → polished Paper artboards (Color Palette, Typography, Brand Assets).

## Scope

**Include:** Brand palette (Tier 1 primitives), color scales/variants, gradients, font families with specimens, logos, icons, and any brand-specific color patterns found in DESIGN.md.

**Exclude:** Semantic tokens (surface, content, action, status, edge), UI components (buttons, cards, windows), spacing scales, shadows. Those belong in `/p-component-import`.

## Prerequisites

- **Paper MCP** (`mcp__paper__*`). If unavailable: "This skill requires Paper MCP."
- **DESIGN.md** preferred. If none: suggest `/p-design-doc` first. For raw CSS: read `references/source-codebase.md` and use `scripts/extract-tokens.sh`.

## Pipeline

### Step 1: Extract

Read the project's DESIGN.md. Collect everything in the color system and typography sections:

**Always present:**
- **Tier 1 brand colors** — name, hex (the "never use directly" palette IS what we render)
- **Font families** — name, CSS variable, available weights, usage description
- **Design philosophy** — key adjectives for aesthetic direction

**Include if present in DESIGN.md:**
- Transparent/opacity variants of brand colors
- Color scales (e.g., accent at multiple opacity steps)
- Gradients (name, CSS value, description)
- Specialty color groups (category colors, status colors as brand primitives, effect colors)
- Border system colors (bevel, glow, outline — whatever the brand uses)
- Logos — file paths, variants (light/dark, full/icon)
- Icons — icon set, key icons, file paths

**Finding assets:** Search the project for logo/icon files:
- Common paths: `public/`, `assets/`, `src/assets/`, `public/images/`
- Common patterns: `logo*`, `icon*`, `favicon*`, `brand*`
- SVG preferred, PNG acceptable. AVIF/WebP also supported via img tags.
- **Background/hero images** — also collect any branded background images (nebula, gradients, textures) used in the project. These are brand assets too.
- **Sort icons by file size.** SVGs over ~10KB are likely complex illustrations, not simple icons. Categorize into:
  - **Small** (<10KB): can be inlined directly via `<img>` (Paper will inline the SVG)
  - **Large** (>10KB): must be converted to PNG first (see Step 5)
- Ask user to confirm which assets to include.

Present summary to user. Confirm before rendering.

### Step 2: Prepare

Read `references/paper-mcp.md` for Paper MCP patterns.

1. `get_basic_info` — file state, loaded fonts
2. `get_font_family_info` per font — verify availability, note substitutions
3. Create artboards (all **1600px wide**, brand background color from DESIGN.md):
   - Color Palette
   - Typography
   - Brand Assets (logos + icons) — skip if no assets found

### Step 3: Render Color Palette

Read `references/brand-layout.md` § Color Palette for HTML patterns. Substitute project values.

Build one group per `write_html` call:

1. **Header** — `{PROJECT} DNA` in display font (48px) + `COLOR PALETTE` in mono (14px, muted accent, letter-spaced uppercase)
2. **Brand Primitives** — large swatches (120×140px min), subtle border, name in UI font + hex in mono below each
3. **Additional color groups** — render each group found in Step 1 as its own section. Use the layout pattern that fits the data:
   - Opacity/alpha scales → row of squares with % labels
   - Named color groups (categories, statuses) → circles or pills with name + hex
   - Gradients → wide rectangles (300×60px) showing the actual CSS gradient, label below
   - Border system colors → render the actual visual effect (e.g., bevel boxes, glow rings), NOT CSS code as text

**Screenshot checkpoints** every 2-3 groups. Fix before continuing.

### Step 4: Render Typography

Read `references/brand-layout.md` § Typography for HTML patterns.

1. **Header** — `{PROJECT} DNA` in display font + `TYPOGRAPHY` in mono
2. **Font cards** (one per family) — bordered card (1px accent border, rounded) containing:
   - Top-left: CSS var name in mono (accent color, 12px, uppercase)
   - Top-right: weight list in mono (muted, 12px)
   - Large specimen: font name rendered in ITS OWN font (~48px)
   - Alphabet row: full A-Z + a-z + 0-9 in the font (~18px, slightly muted)
   - Bottom: usage description in mono (muted, 11px)

**Screenshot checkpoints** after card 2 and final card.

### Step 5: Render Brand Assets

Skip this step if no logos or icons were found in Step 1.

1. **Header** — `{PROJECT} DNA` in display font + `BRAND ASSETS` in mono
2. **Logos** — display each variant at a comfortable size on the brand background. Label each with variant name. Use `<img>` with local asset server: `http://localhost:29979/media/{absolute-path}`
3. **App Icons** — favicon, webclip, etc. at native or comfortable size with dimension labels.
4. **Icons** — grid of key icons at consistent size (32-48px). Label each with name.
   - **Small SVGs** (<10KB): reference directly via `<img src="http://localhost:29979/media/{path}">`. Paper will inline the SVG content.
   - **Large SVGs** (>10KB): Paper inlines SVG content from `<img>` tags, so large/complex SVGs (100KB+) will produce massive responses and may break rendering. **Convert to PNG first** using macOS Quick Look: `qlmanage -t -s 256 -o /tmp/ {path}.svg`, then reference the PNG: `<img src="http://localhost:29979/media/tmp/{name}.svg.png">`
   - If `qlmanage` is unavailable, create labeled placeholder cards with the icon name and a note about file size.
5. **Background Images** — show branded backgrounds (nebula, textures, hero images) as preview thumbnails (~420×240px) with filename labels. AVIF/WebP/PNG all work via `<img>` tags.

**Screenshot checkpoint** after logos, after icons, after backgrounds.

### Step 6: Verify & Finish

1. **Check for duplicates** — before finalizing, `get_children` on each section and verify no duplicate nodes were created (e.g., multiple logo instances, repeated icon entries). Delete any duplicates.
2. Set all artboard heights to `fit-content`
3. Final screenshot of each artboard
4. Spot-check: do rendered hex values match DESIGN.md source? Flag mismatches.
5. `finish_working_on_nodes`

### Step 7: Node Registry

`get_children` on each artboard. Map layer names → node IDs.
Append to `~/.claude/skills/p-content/references/node-registry.md` under `## Brand`.

Report: artboard count, color count, font count, asset count, registry path.

## Styling Rules

- **Brand aesthetic** — artboard background, fonts, and accent colors come FROM the brand. The manual IS the brand, not a generic template.
- **Header**: `{PROJECT} DNA` in display font + subtitle in mono small caps. This is the naming pattern.
- **Section headers**: mono font, uppercase, accent color, letter-spaced
- **Hex labels**: always mono font, reduced opacity (40-65%)
- **Named layers**: `layer-name` attribute on EVERY semantic group
- **No semantic tokens**: NEVER render surface/content/action/status/edge token rows. Only Tier 1 primitives.
- **Large swatches**: big enough to FEEL the color (120px+ wide). Thumbnails are useless.
- **Generous spacing**: 32-48px section padding, sections breathe
- **1600px wide**: all artboards, consistent sizing
- **Visual effects = visual**: render actual borders/glows/shadows, NOT CSS code as text
- **Font specimens**: rendered in the font itself, not described in prose
- **Logo display**: show on brand-appropriate background, never clip or squeeze

## Team Delegation Notes

When delegating to a team of agents:
- **Different artboards can be parallelized** — agents working on separate artboards (e.g., Color Palette vs Brand Assets) won't conflict.
- **Same artboard = sequential** — multiple agents writing to the same artboard will create duplicates and ordering issues.
- **Repo work is independent** — code cleanup (deleting unused fonts, replacing token values) can run in parallel with all Paper work.
- **Large SVG warning** — explicitly warn agents about the >10KB SVG inlining issue. Agents without this context will try `<img>` tags and produce broken results.
- **Verify after agents finish** — always screenshot and `get_children` on each artboard after team agents complete. Check for duplicates, broken nodes, and ordering issues.

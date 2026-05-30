---
name: p-code-import
description: >
  Import actual website pages or app screens into Paper by reading source code (React, HTML,
  CSS) and recreating them as Paper artboards. Reads component structure, styles, and layout
  from a local repo or GitHub, then translates to Paper's inline-CSS HTML. Use when: "import
  this page", "recreate the homepage in Paper", "import from code", "code to Paper", or user
  provides a repo path and wants a page visualized. Requires Paper MCP (mcp__paper__*).
---

# Code Import

Source code → faithful Paper artboard recreation of a page or screen.

## Scope

**Include:** Full page layouts, hero sections, navigation, content sections, footers — any visible UI from source code.

**Exclude:** Brand tokens (use `/p-brand-import`), component libraries (use `/p-component-import`). This skill renders PAGES, not token catalogs.

## Prerequisites

- **Paper MCP** (`mcp__paper__*`). If unavailable: "This skill requires Paper MCP."
- **Source code access** — local repo path or GitHub URL

## Pipeline

### Step 1: Identify Source

If not provided in the prompt, ask the user:

1. **Local path** — absolute path to the project directory
2. **GitHub repo** — clone URL or owner/repo (use `gh repo clone`)

Then ask which page(s) to import (e.g., "homepage", "dashboard", "landing page").

### Step 2: Read & Analyze

1. **Find the page entry point** — look for the route file, page component, or HTML file:
   - Next.js: `app/page.tsx`, `app/(routes)/page.tsx`, `pages/index.tsx`
   - React: `src/App.tsx`, component files
   - Static: `index.html`

2. **Trace the component tree** — read each component the page imports. Build a mental model of the full page layout (sections, nesting, content).

3. **Extract styles** — read relevant CSS/SCSS/Tailwind config:
   - CSS custom properties and token files
   - Tailwind theme config
   - Component-level styles (CSS modules, styled-components, inline)
   - Global styles

4. **Resolve assets** — find image paths, SVGs, icons used on the page. Note absolute paths for Paper's local asset server (`http://localhost:29979/media/{path}`).

5. **Check DESIGN.md** — if the project has one, use it as the style truth source for token values.

Present a page structure summary to the user. Confirm before rendering.

### Step 3: Prepare

Read `references/paper-mcp.md` for Paper MCP patterns.

1. `get_basic_info` — check file state, loaded fonts
2. `get_font_family_info` per font used on the page — verify availability
3. Determine artboard dimensions:
   - Desktop page: **1440px wide**, height = fit-content
   - Mobile page: **375px wide**, height = fit-content
   - Custom: match the page's actual viewport if specified
4. `create_artboard` — named after the page (e.g., "Homepage", "Dashboard")

### Step 4: Render Page

Build one section per `write_html` call. Follow page order top-to-bottom:

1. **Navigation/Header** — logo, nav links, CTA buttons
2. **Hero section** — headline, subtext, primary CTA, hero image/gradient
3. **Content sections** — feature grids, testimonials, stats, etc.
4. **Footer** — links, copyright, social icons

**Translation rules:**
- React components → plain HTML divs with inline styles
- Tailwind classes → resolved to actual CSS values
- CSS variables → resolved to their computed values
- `className` → `style` attribute with equivalent inline CSS
- Responsive classes → render at the target viewport width
- Images/SVGs → `<img>` with local asset server path
- Conditional rendering → render the default/primary state

**Screenshot checkpoints** every 2-3 sections. Compare against the source visually. Fix before continuing.

### Step 5: Verify & Finish

1. Set artboard height to `fit-content`
2. Final screenshot — does it look like the actual page?
3. Check: colors, fonts, spacing, layout fidelity against source
4. `finish_working_on_nodes`

Report: page name, section count, artboard dimensions.

## Styling Rules

- **Faithful recreation** — the Paper artboard should look like the actual page. This is NOT a redesign.
- **Resolve everything** — no CSS variables, Tailwind classes, or tokens in the output. All styles must be resolved to final values.
- **Inline styles only** — Paper constraint. Every element gets a `style` attribute.
- **flex layout** — Paper supports `display: flex` only. No grid, no inline, no margins. Convert grid layouts to flex equivalents.
- **Local images** — use `http://localhost:29979/media/{absolute-path}` for project images
- **Named layers** — `layer-name` on major sections (nav, hero, features, footer)
- **px units** — font-size and line-height in px, letter-spacing in em
- **Font substitution** — if a project font isn't available in Paper, note the substitution and pick the closest available match

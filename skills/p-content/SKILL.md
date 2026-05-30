---
name: p-content
description: >
  Generate social graphics for Twitter/X threads using existing Paper brand components.
  Composes graphics by cloning components from a brand manual, swapping text, and
  optionally uploading to Typefully. Reads graphic templates from the project's DESIGN.md.
  Use when the user says "make a graphic", "create social image", "generate thread graphic",
  "make an image for this tweet", "p-content", or has thread content and wants a visual
  graphic for it.
  Requires: Paper MCP (mcp__paper__*) configured. Brand manual must exist in Paper
  (run /p-brand-import first). Project DESIGN.md with Social Graphic Templates section required.
  Optional: Typefully MCP for upload.
---

# Content Graphics

Generate social graphics for Twitter threads by cloning existing Paper brand components.

## Prerequisites

- **Paper MCP**: `mcp__paper__*` tools available
- **Brand manual**: Must exist in Paper (run `/p-brand-import` + `/p-component-import` if not)
- **Node registry**: Read `references/node-registry.md` for node IDs — populated by both `/p-brand-import` (## Brand section: color swatches, font specimens) and `/p-component-import` (## Components section: buttons, badges, cards, windows)
- **DESIGN.md**: Project must have a DESIGN.md with Part 3: Social Graphic Templates
- **Typefully MCP** (optional): `mcp__typefully__*` for media upload

If node registry is empty or missing, abort: "Run /p-brand-import and /p-component-import first."
If no DESIGN.md found, suggest: "Run /p-design-doc first to create one."

## Pipeline

### Step 1: Identify Content

Accept thread text from:
- User pastes thread content directly
- Reference a Typefully draft ID
- Output from /voice-to-content pipeline

### Step 2: Locate DESIGN.md

Ask the user: "Where is the project's DESIGN.md?"
Read Part 3 (Social Graphic Templates) for template definitions.

### Step 3: Select Template

Match thread type to template from DESIGN.md:

| Thread starts with... | Template |
|----------------------|----------|
| A bold claim or hook | Hook Card |
| A number or statistic | Stat Hero |
| Someone's words/insight | Quote Panel |
| Tips, steps, or list | List Graphic |
| News or launch | Announcement |

Ask the user to confirm template choice if ambiguous.

### Step 4: Compose Graphic

Read `references/paper-mcp.md` for Paper patterns.
Read `references/node-registry.md` for component node IDs.

1. `create_artboard` — dimensions and background from template definition
2. Follow the template's layout steps from DESIGN.md
3. Clone components using `<x-paper-clone node-id="..." />`
4. Swap text with `set_text_content`
5. Adjust styles with `update_styles` if needed
6. `get_screenshot` — review checkpoint
7. `finish_working_on_nodes`

### Step 5: Export (optional)

If Typefully MCP is available and user wants to upload:
1. `get_screenshot` at scale=2 for high-res
2. `typefully_create_media_upload` with the screenshot
3. `typefully_edit_draft` to attach media to existing draft
4. Return the draft URL

## Important Rules

- **Clone, don't recreate** — always clone from brand manual components
- **Templates from DESIGN.md** — never hardcode template layouts in this skill
- **One visual group per write_html** — keep incremental
- **Max 8 words in headline** — social graphics need to be scannable
- **1600x900 default** — unless DESIGN.md or user specifies otherwise
- **Always create drafts** — never publish or schedule on Typefully

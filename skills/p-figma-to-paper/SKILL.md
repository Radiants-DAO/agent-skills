---
name: p-figma-to-paper
description: >
  Import Figma designs into Paper MCP as HTML/CSS artboards. Translates Figma nodes
  from React/Tailwind to inline CSS. Supports single nodes via Figma MCP and bulk
  operations via Figma REST API. Use when the user says "import from Figma",
  "Figma to Paper", "rebuild this Figma design in Paper", "import this Figma frame",
  or provides a Figma URL and wants it recreated in Paper.
  Requires: Paper MCP (mcp__paper__*) and Figma MCP (mcp__claude_ai_Figma__*) configured.
---

# Figma to Paper

Rebuild Figma designs in Paper as HTML/CSS artboards.

## Prerequisites

- **Paper MCP**: `mcp__paper__*` tools available
- **Figma MCP**: `mcp__claude_ai_Figma__*` tools available
- If either missing, abort with install guidance.

## Pipeline

### Step 1: Load Paper's Figma Import Guide

Call `get_guide({ topic: "figma-import" })` to retrieve Paper's built-in Figma import workflow.
Use this as the primary reference — it may contain updated steps or constraints.

### Step 2: Parse Input

Extract fileKey and nodeId from the Figma URL:
- `figma.com/design/:fileKey/:fileName?node-id=:nodeId` → nodeId uses `:` not `-`
- If no nodeId, ask the user which frame to import

### Step 3: Get Design Context

For **single node** imports:
```
get_design_context(nodeId, fileKey) → code + screenshot + asset URLs
```

For **bulk imports** (full page or multiple frames):
Read `references/figma-api.md` for REST API batch endpoints.
Use `GET /v1/files/:key?depth=2` to discover all frames, then `GET /v1/images/:key?ids=...` for batch image export.

### Step 4: Translate to Paper HTML

Read `references/paper-mcp.md` for Paper constraints.

1. Study the `get_design_context` code output and screenshot
2. Translate React/Tailwind to inline HTML/CSS (see `references/figma-api.md` Translation Rules)
3. If a brand manual exists in Paper, match its tokens instead of Figma's raw pixel values
4. Create artboard matching the Figma frame dimensions
5. Build incrementally — one visual group per `write_html`
6. Use asset URLs from the response directly as `<img src>`

### Step 5: Review and Refine

Take screenshot, compare against Figma reference:
- Call `get_screenshot` on both the Figma node and Paper artboard
- Check spacing, typography, color accuracy, alignment
- Fix issues with `update_styles` (targeted, not full rebuild)

Call `finish_working_on_nodes` when done.

## Important Rules

- **Prefer brand tokens over Figma pixels** — if a brand manual exists, use its colors/fonts/spacing
- **Asset URLs expire** — Figma CDN URLs last 7 days. For permanent assets, save locally first.
- **One visual group per write_html** — never batch an entire component
- **Screenshot after every 2-3 modifications** — mandatory review checkpoints

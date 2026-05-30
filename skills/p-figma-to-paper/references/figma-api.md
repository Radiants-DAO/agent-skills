# Figma API Reference

## MCP Tools (single-node operations)

- `get_design_context(nodeId, fileKey)` — Returns React/Tailwind code + screenshot + asset URLs. Primary tool for design-to-code.
- `get_screenshot(nodeId, fileKey)` — Visual reference of a node.
- `get_metadata(nodeId, fileKey)` — Node properties without code generation.

Extract fileKey and nodeId from URLs:
- `figma.com/design/:fileKey/:fileName?node-id=:nodeId` → convert `-` to `:` in nodeId

## REST API (batch operations)

Base: `https://api.figma.com`. Auth: `X-FIGMA-TOKEN` header.

### Batch-fetch node metadata (1 call for entire file)
```
GET /v1/files/:key?depth=2
```
Returns pages + top-level frames. Use `depth=1` for pages only.

### Batch-fetch specific nodes (up to ~500 per call)
```
GET /v1/files/:key/nodes?ids=1:1,1:2,1:3&depth=2
```

### Batch-export images (multiple nodes, one call)
```
GET /v1/images/:key?ids=1:1,1:2,1:3&format=png&scale=2
```
Returns temporary CDN URLs (30-day expiry). Max 32 megapixels per image.

### All image fills in a file (one call, no IDs needed)
```
GET /v1/files/:key/images
```
URLs expire in 14 days.

## Rate Limits (Tier 1)

| Plan | Limit |
|------|-------|
| Professional | 10/min |
| Organization | 15/min |
| Enterprise | 20/min |

## Paper's Built-in Figma Guide

Before writing custom translation logic, call:
```
get_guide({ topic: "figma-import" })
```
This returns Paper's own step-by-step Figma import workflow. Use it as the primary reference.

## Translation Rules: Figma → Paper HTML

- Tailwind classes → inline CSS equivalents
- `flex` / `items-center` / `gap-4` → `display:flex; align-items:center; gap:16px`
- `className` → `style` attribute
- `rounded-lg` → `border-radius: 8px`
- React components → plain `<div>` / `<span>` with inline styles
- Image URLs from `get_design_context` assets → `<img src="...">` (7-day expiry)
- NO: grid, margin, table, inline display

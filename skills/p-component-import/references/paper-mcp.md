# Paper MCP Patterns

## Tool Sequence — Writing

1. `get_basic_info` — check file, artboards, loaded fonts
2. `get_font_family_info` — verify font availability before writing
3. `find_placement` — get suggested x/y for new artboard without overlap
4. `create_artboard` — new top-level frame with size + background
5. `start_working_on_nodes` — show working indicator on artboards being edited
6. `write_html` (mode: insert-children) — add content incrementally, ONE visual group per call
7. `get_screenshot` — mandatory review every 2-3 modifications
8. `update_styles` — targeted style fixes (batch multiple nodeIds)
9. `finish_working_on_nodes` — MANDATORY when done editing

## Tool Sequence — Reading

- `get_selection` — IDs, names, types, size of currently selected nodes
- `get_node_info` — details for a node by ID (size, visibility, parent, children, text content)
- `get_children` — direct children of a node (IDs, names, types, child counts)
- `get_tree_summary` — compact text summary of a node's subtree hierarchy (optional depth)
- `get_computed_styles` — computed CSS for one or more nodes (batch)
- `get_guide` — retrieve guided workflows (e.g. `get_guide({ topic: "figma-import" })`)

## Tool Sequence — Content Manipulation

- `set_text_content` — set text on one or more Text nodes (batch)
- `duplicate_nodes` — deep-clone nodes; returns new IDs and descendant ID map
- `rename_nodes` — rename one or more layers (batch)
- `delete_nodes` — delete nodes and all descendants

## CSS Constraints

- Inline styles only (`style="..."`)
- `display: flex` for all layout containers
- NO: grid, inline, margins, tables
- `border-box` sizing assumed
- Google Fonts + local fonts available by family name
- Use `px` for font-size and line-height, `em` for letter-spacing

## Write Small, Write Often

Each `write_html` call = ONE visual group (a header, a row, a button bar, a card shell).
If writing >15 lines of HTML, break it up. The user sees real-time rendering.

## Clone Pattern

```html
<x-paper-clone node-id="XX-0" style="padding: 10px;" />
```

Use `duplicate_nodes` + `set_text_content` + `update_styles` when more efficient than writing new HTML.

## Local Asset Linking

```html
<img src="http://localhost:29979/media/Users/name/path/to/file.png">
```

## Review Checkpoints

After 2-3 modifications, call `get_screenshot` and evaluate:
- Spacing: uneven gaps, cramped groups?
- Typography: hierarchy, size, readability?
- Contrast: text legible, elements distinct?
- Alignment: vertical lanes consistent?
- Clipping: content cut off? Use `height: "fit-content"` if overflowing.
- Repetition: overly grid-like sameness? Vary scale, weight, or spacing.

## Layer Naming

Set `layer-name` attribute on semantic elements for discoverability:
```html
<div layer-name="Hero Section" style="...">
```

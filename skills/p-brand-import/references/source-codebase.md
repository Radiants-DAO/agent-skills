# Source Adapter: Codebase

Extract design tokens from CSS/Tailwind/SCSS files and render them as Paper artboards.

## Step 1: Check for DESIGN.md

Before extracting from raw CSS, check if the project has a DESIGN.md:
- Look for `DESIGN.md` at the project root
- Ask the user: "Does this project have a DESIGN.md or design spec?"

If DESIGN.md exists, use it as the primary source — it has curated tokens, semantic groupings, and component descriptions. Fall back to raw CSS extraction only for tokens not documented in DESIGN.md.

If no DESIGN.md exists, suggest running `/p-design-doc` first.

## Step 2: Locate Token Files

If extracting from CSS, search the project for token sources (run in parallel):
- `globals.css`, `variables.css`, `tokens.css`, `theme.css`
- `tailwind.config.*` (JS/TS)
- Any file with `--color-`, `--font-`, `--spacing-` custom properties

Ask the user to confirm the source file(s) if multiple candidates found.

## Step 3: Extract Tokens

Run the bundled script for a quick inventory:
```bash
~/.claude/skills/p-brand-import/scripts/extract-tokens.sh "<css-file>"
```

Then read the file directly for the full picture. Look for:

### Colors
- CSS custom properties: `--color-*`, `--*` with hex/rgba values
- Tailwind theme extensions: `colors: { ... }`
- Semantic aliases: surface, content, action, status groupings
- Opacity scales: `rgba()` variants of a base color

### Typography
- Font family variables: `--font-*`
- `@font-face` declarations (note file paths for local fonts)
- Type scale: heading/body/caption sizes
- Weight variants per family

### Patterns
- Border systems (bevel, rounded, etc.)
- Shadow/glow effects
- Gradient definitions

## Step 4: Render to Paper

For each token category, create an artboard. Recommended layout:

Follow the rendering pipeline in SKILL.md (Steps 3-5) for artboard creation. For component extraction, use `/p-component-import`.

## Step 5: Generate Node Registry

After all artboards are built, catalog created nodes:

```
get_children on each artboard → collect component name + node ID
```

Save as `references/node-registry.md` in the p-content skill directory:
```markdown
# Node Registry — [Project Name]
## Colors Artboard: [artboard-id]
- Green swatch: [node-id]
...
## Components Artboard: [artboard-id]
- btn-mono: [node-id]
- btn-primary: [node-id]
- card-default: [node-id]
...
```

# Radiants Agent Skills

Agent Skills for Radiants, RDNA, and RadOS authoring workflows.

## Install

List available skills:

```bash
npx skills add Radiants-DAO/agent-skills --list
```

Install the core Radiants authoring skill for Codex:

```bash
npx skills add Radiants-DAO/agent-skills --skill radiants-authoring --agent codex
```

Install Paper/design workflow skills for Codex:

```bash
npx skills add Radiants-DAO/agent-skills --skill p-brand-import p-component-import p-content --agent codex
```

Install all Radiants skills for Codex:

```bash
npx skills add Radiants-DAO/agent-skills --skill '*' --agent codex
```

## Skills

- `radiants-authoring` - Author interfaces with `@rdna/radiants` and RDNA component conventions.
- `rados-app-authoring` - Build or modify RadOS apps through catalog, window, state, and test patterns.
- `radiants-design-qa` - Review Radiants/RadOS UI changes for design-system quality.
- `rad-debug` - Debug Radiants/RDNA/RadOS failures with evidence-first triage.
- `rad-visual-qa` - Browser-based visual QA for Rad web surfaces.
- `rad-design-system-qa` - Design-system drift review for Rad UI code.
- `rad-pretext-authoring` - Pretext text measurement and editorial layout patterns.

## Paper Skills

Paper skills are grouped under "Paper" in `skills.sh.json` and require Paper MCP tools in the active agent environment.

- `p-brand-import` - Import brand identity into Paper as visual brand manual artboards.
- `p-code-import` - Recreate actual pages or screens from source code in Paper.
- `p-component-import` - Import UI components into Paper as a reusable component library.
- `p-content` - Generate social graphics from Paper brand components.
- `p-design-doc` - Generate a `DESIGN.md` from project tokens and CSS.
- `p-figma-to-paper` - Translate Figma designs into Paper artboards.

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

Install all Radiants skills for Codex:

```bash
npx skills add Radiants-DAO/agent-skills --skill '*' --agent codex
```

## Skills

- `radiants-authoring` - Author interfaces with `@rdna/radiants` and RDNA component conventions.
- `rados-app-authoring` - Build or modify RadOS apps through catalog, window, state, and test patterns.
- `radiants-design-qa` - Review Radiants/RadOS UI changes for design-system quality.


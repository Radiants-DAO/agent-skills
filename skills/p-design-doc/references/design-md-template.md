# DESIGN.md Template

## Required Structure

A DESIGN.md follows three parts:

### Part 1: Design System (universal)

**Section 1: Design Philosophy**
- 2-3 sentences on the emotional/aesthetic intent
- Key adjectives that describe the visual identity

**Section 2: Color System**
- Tier 1: Brand palette — named primitives with hex values (NEVER used directly in code)
- Tier 2: Semantic tokens — organized by role:
  - Surface: `surface-primary`, `surface-secondary`, `surface-elevated`, etc.
  - Content: `content-primary`, `content-secondary`, `content-muted`, etc.
  - Edge: `edge-primary`, `edge-muted`, `edge-focus`, etc.
  - Action: `action-primary`, `action-secondary`, `action-destructive`, etc.
  - Status: `status-success`, `status-warning`, `status-error`, `status-info`
- If dark/light modes exist, show both values in a two-column table

**Section 3: Typography**
- Font families with semantic roles (heading, body, mono, UI)
- Type scale table: name → size → weight → line-height → usage
- Letter-spacing rules
- Font rendering notes (pixel fonts, anti-aliasing, etc.)

**Section 4: Spacing**
- Scale system (4px grid, em-based, Tailwind, etc.)
- Reference table with values

**Section 5: Shadows & Elevation**
- Named levels with CSS values
- Mode-specific variants if applicable

**Section 6: Motion**
- Duration tokens
- Easing curves with names
- Reduced motion behavior

**Section 7: Component Patterns**
- Button variants (name, visual description, when to use)
- Card variants
- Badge/tag variants
- Any other recurring component patterns
- Include bevel, glass, gradient, or other distinctive border/surface treatments

### Part 2: Application-Specific (product layer)

Product-specific layout, window systems, panel patterns, navigation, etc.
Only include what's unique to the application beyond the design system.

### Part 3: Social Graphic Templates

Templates for generating social media graphics from the design system.
Each template defines: artboard size, layout structure, which components to clone, text slots.

**Standard templates:**

1. **Hook Card** — bold headline grab (opening tweet graphic)
2. **Stat Hero** — leads with a number/data point
3. **Quote Panel** — features someone's words
4. **List Graphic** — tips, steps, or key points
5. **Announcement** — dramatic news/launch card

Each template must specify:
- Artboard dimensions (default: 1600x900)
- Background: which surface token
- Layout: flex direction, positioning, spacing
- Components to clone (by layer name from brand manual)
- Font choices: which family, size, weight for each text element
- Text slots: what content goes where, max word counts
- Optional elements: badges, CTAs, avatars

### Part 4: Hard-Won Rules (optional)

Implementation footguns discovered during development.
Start empty, populate as issues are found.

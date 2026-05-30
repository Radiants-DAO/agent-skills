# Component Layout Reference

HTML snippet patterns for Paper component artboards. Replace `{PLACEHOLDER}` values with project data from DESIGN.md.

## Button

Render the button's default state. Use actual gradient/color/border values from DESIGN.md.

```html
<div layer-name="btn-{variant}" style="display: flex; align-items: center; justify-content: center; padding: {VERT_PAD} {HORIZ_PAD}; background: {BG}; border: {BORDER}; border-radius: {RADIUS}; gap: 8px;">
  <span style="font-family: '{BUTTON_FONT}'; font-size: {SIZE}; color: {TEXT_COLOR}; text-transform: uppercase; letter-spacing: 0.05em;">{LABEL}</span>
</div>
```

For gradient backgrounds: `background: linear-gradient(...)` with the exact gradient from DESIGN.md.

## Button Row (all variants side by side)

```html
<div layer-name="Buttons" style="display: flex; flex-direction: column; gap: 12px; padding: 32px 48px;">
  <span style="font-family: '{MONO_FONT}'; font-size: 13px; color: {SECTION_ACCENT}; letter-spacing: 0.15em; text-transform: uppercase;">BUTTONS</span>
  <div style="display: flex; gap: 16px; align-items: center; flex-wrap: wrap;">
    <!-- Repeat: one btn-{variant} per variant -->
  </div>
  <div style="display: flex; gap: 16px;">
    <!-- Repeat: variant labels in mono below -->
    <span style="font-family: '{MONO_FONT}'; font-size: 11px; color: {ACCENT_MUTED}; min-width: {BUTTON_WIDTH};">{variant name} — {context}</span>
  </div>
</div>
```

## Badge

```html
<div layer-name="badge-{name}" style="display: flex; align-items: center; gap: 6px; padding: 4px 12px; background: {BG}; border: 1px solid {BORDER_COLOR}; border-radius: {RADIUS};">
  <div style="width: 8px; height: 8px; background: {DOT_COLOR}; border-radius: 50%;"></div>
  <span style="font-family: '{BADGE_FONT}'; font-size: 12px; color: {TEXT_COLOR}; text-transform: uppercase; letter-spacing: 0.08em;">{LABEL}</span>
</div>
```

## Badge Row

```html
<div layer-name="Badges" style="display: flex; flex-direction: column; gap: 12px; padding: 32px 48px;">
  <span style="font-family: '{MONO_FONT}'; font-size: 13px; color: {SECTION_ACCENT}; letter-spacing: 0.15em; text-transform: uppercase;">BADGES</span>
  <div style="display: flex; gap: 12px; flex-wrap: wrap;">
    <!-- Repeat: one badge-{name} per badge -->
  </div>
</div>
```

## Card

```html
<div layer-name="card-{variant}" style="display: flex; flex-direction: column; gap: 16px; padding: {PADDING}; background: {BG}; border: {BORDER}; border-radius: {RADIUS}; width: 320px;">
  <span style="font-family: '{HEADING_FONT}'; font-size: 18px; color: {HEADING_COLOR};">{Card Title}</span>
  <span style="font-family: '{BODY_FONT}'; font-size: 14px; color: {BODY_COLOR};">Sample body text for this card variant.</span>
</div>
```

## Card Row

```html
<div layer-name="Cards" style="display: flex; flex-direction: column; gap: 12px; padding: 32px 48px;">
  <span style="font-family: '{MONO_FONT}'; font-size: 13px; color: {SECTION_ACCENT}; letter-spacing: 0.15em; text-transform: uppercase;">CARDS</span>
  <div style="display: flex; gap: 24px; flex-wrap: wrap;">
    <!-- Repeat: one card-{variant} per variant -->
  </div>
</div>
```

## Window Shell (if the design system has a window/panel pattern)

```html
<div layer-name="app-window" style="display: flex; flex-direction: column; width: 480px; border: {WINDOW_BORDER}; border-radius: {RADIUS}; overflow: hidden; background: {WINDOW_BG};">
  <!-- Taskbar -->
  <div layer-name="taskbar" style="display: flex; align-items: center; padding: 8px 12px; background: {TASKBAR_BG}; gap: 8px;">
    <span style="font-family: '{MONO_FONT}'; font-size: 12px; color: {TASKBAR_TEXT}; text-transform: uppercase; letter-spacing: 0.05em;">{WINDOW_TITLE}</span>
  </div>
  <!-- Content area -->
  <div style="display: flex; flex-direction: column; padding: 24px; gap: 12px;">
    <span style="font-family: '{BODY_FONT}'; font-size: 14px; color: {BODY_COLOR};">Window content area</span>
  </div>
</div>
```

## Placeholder Key

| Placeholder | Source |
|---|---|
| `{MONO_FONT}` | Chrome/technical mono font |
| `{BUTTON_FONT}` | Font used on buttons |
| `{BADGE_FONT}` | Font used on badges |
| `{HEADING_FONT}` | Heading/display font |
| `{BODY_FONT}` | Body text font |
| `{SECTION_ACCENT}` | Section header accent color |
| `{ACCENT_MUTED}` | Muted accent for labels |
| `{BG}` | Component background (solid, gradient, or transparent) |
| `{BORDER}` | Full border shorthand from DESIGN.md |
| `{RADIUS}` | Border radius from DESIGN.md |
| `{TEXT_COLOR}` | Component text color |

# Brand Layout Reference

HTML snippet patterns for Paper artboards. Replace `{PLACEHOLDER}` values with project data.

## Color Palette

### Header

```html
<div layer-name="Header" style="display: flex; align-items: baseline; gap: 16px; padding: 48px 48px 0 48px;">
  <span style="font-family: '{DISPLAY_FONT}'; font-size: 48px; color: {TEXT_PRIMARY}; letter-spacing: 0.05em;">{PROJECT} DNA</span>
  <span style="font-family: '{MONO_FONT}'; font-size: 14px; color: {ACCENT_MUTED}; letter-spacing: 0.2em; text-transform: uppercase;">COLOR PALETTE</span>
</div>
```

### Brand Primitives

```html
<div layer-name="Brand Primitives" style="display: flex; flex-direction: column; gap: 12px; padding: 32px 48px;">
  <span style="font-family: '{MONO_FONT}'; font-size: 13px; color: {SECTION_ACCENT}; letter-spacing: 0.15em; text-transform: uppercase;">BRAND PRIMITIVES</span>
  <div style="display: flex; gap: 16px;">
    <!-- Repeat per color -->
    <div layer-name="{color-name}" style="display: flex; flex-direction: column; gap: 6px;">
      <div style="width: 120px; height: 140px; background: {HEX}; border: 1px solid {ACCENT_30}; border-radius: 4px;"></div>
      <span style="font-family: '{UI_FONT}'; font-size: 13px; color: {TEXT_PRIMARY};">{Name}</span>
      <span style="font-family: '{MONO_FONT}'; font-size: 11px; color: {ACCENT_MUTED};">{HEX}</span>
    </div>
  </div>
</div>
```

### Color Scale (opacity/tint steps of a single color)

```html
<div layer-name="{SCALE_NAME}" style="display: flex; flex-direction: column; gap: 12px; padding: 32px 48px;">
  <span style="font-family: '{MONO_FONT}'; font-size: 13px; color: {SECTION_ACCENT}; letter-spacing: 0.15em; text-transform: uppercase;">{SECTION_TITLE}</span>
  <div style="display: flex; gap: 8px;">
    <!-- Repeat per step -->
    <div style="display: flex; flex-direction: column; gap: 4px; align-items: center;">
      <div style="width: 80px; height: 60px; background: {COLOR_AT_STEP}; border-radius: 4px;"></div>
      <span style="font-family: '{MONO_FONT}'; font-size: 11px; color: {ACCENT_MUTED};">{STEP_LABEL}</span>
    </div>
  </div>
</div>
```

### Named Color Group (categories, statuses, or any labeled set)

```html
<div layer-name="{GROUP_NAME}" style="display: flex; flex-direction: column; gap: 12px; padding: 32px 48px;">
  <span style="font-family: '{MONO_FONT}'; font-size: 13px; color: {SECTION_ACCENT}; letter-spacing: 0.15em; text-transform: uppercase;">{SECTION_TITLE}</span>
  <div style="display: flex; gap: 24px; flex-wrap: wrap;">
    <!-- Repeat per color -->
    <div style="display: flex; align-items: center; gap: 8px;">
      <div style="width: 20px; height: 20px; background: {HEX}; border-radius: 50%;"></div>
      <span style="font-family: '{UI_FONT}'; font-size: 13px; color: {TEXT_PRIMARY};">{Name}</span>
      <span style="font-family: '{MONO_FONT}'; font-size: 11px; color: {ACCENT_MUTED};">{HEX}</span>
    </div>
  </div>
</div>
```

### Gradients

```html
<div layer-name="Gradients" style="display: flex; flex-direction: column; gap: 12px; padding: 32px 48px;">
  <span style="font-family: '{MONO_FONT}'; font-size: 13px; color: {SECTION_ACCENT}; letter-spacing: 0.15em; text-transform: uppercase;">GRADIENTS</span>
  <div style="display: flex; gap: 24px;">
    <!-- Repeat per gradient -->
    <div layer-name="{gradient-name}" style="display: flex; flex-direction: column; gap: 6px;">
      <div style="width: 300px; height: 60px; background: {CSS_GRADIENT}; border-radius: 4px;"></div>
      <span style="font-family: '{MONO_FONT}'; font-size: 11px; color: {ACCENT_MUTED};">{Name} — {description}</span>
    </div>
  </div>
</div>
```

### Border Effect Demo (bevel, glow, outline — render the actual visual, not CSS text)

```html
<div layer-name="{EFFECT_NAME}" style="display: flex; flex-direction: column; gap: 12px; padding: 32px 48px;">
  <span style="font-family: '{MONO_FONT}'; font-size: 13px; color: {SECTION_ACCENT}; letter-spacing: 0.15em; text-transform: uppercase;">{SECTION_TITLE}</span>
  <div style="display: flex; gap: 24px;">
    <!-- Repeat per state/variant. Apply ACTUAL border styles, not descriptions. -->
    <div style="display: flex; flex-direction: column; gap: 8px; align-items: center;">
      <div style="width: 180px; height: 100px; background: {SURFACE}; {BORDER_CSS}; border-radius: 6px; display: flex; align-items: center; justify-content: center;">
        <span style="font-family: '{UI_FONT}'; font-size: 14px; color: {ACCENT_MUTED};">{STATE_LABEL}</span>
      </div>
      <span style="font-family: '{MONO_FONT}'; font-size: 10px; color: {ACCENT_MUTED}; text-align: center;">{CSS_DESCRIPTION}</span>
    </div>
  </div>
</div>
```

## Typography

### Header

```html
<div layer-name="Header" style="display: flex; align-items: baseline; gap: 16px; padding: 48px 48px 0 48px;">
  <span style="font-family: '{DISPLAY_FONT}'; font-size: 48px; color: {TEXT_PRIMARY}; letter-spacing: 0.05em;">{PROJECT} DNA</span>
  <span style="font-family: '{MONO_FONT}'; font-size: 14px; color: {ACCENT_MUTED}; letter-spacing: 0.2em; text-transform: uppercase;">TYPOGRAPHY</span>
</div>
```

### Font Card (repeat per family)

```html
<div layer-name="Font: {FontName}" style="display: flex; flex-direction: column; padding: 24px 32px; border: 1px solid {ACCENT_30}; border-radius: 8px; gap: 16px;">
  <div style="display: flex; justify-content: space-between;">
    <span style="font-family: '{MONO_FONT}'; font-size: 12px; color: {ACCENT_FULL}; letter-spacing: 0.1em; text-transform: uppercase;">{CSS_VAR_NAME}</span>
    <span style="font-family: '{MONO_FONT}'; font-size: 12px; color: {ACCENT_MUTED};">{WEIGHTS}</span>
  </div>
  <span style="font-family: '{THIS_FONT}'; font-size: 48px; color: {TEXT_PRIMARY};">{FontName}</span>
  <span style="font-family: '{THIS_FONT}'; font-size: 18px; color: {ACCENT_MUTED}; letter-spacing: 0.02em;">ABCDEFGHIJKLMNOPQRSTUVWXYZ abcdefghijklmnopqrstuvwxyz 0123456789</span>
  <span style="font-family: '{MONO_FONT}'; font-size: 11px; color: {ACCENT_MUTED};">{usage_description}</span>
</div>
```

## Brand Assets

### Header

```html
<div layer-name="Header" style="display: flex; align-items: baseline; gap: 16px; padding: 48px 48px 0 48px;">
  <span style="font-family: '{DISPLAY_FONT}'; font-size: 48px; color: {TEXT_PRIMARY}; letter-spacing: 0.05em;">{PROJECT} DNA</span>
  <span style="font-family: '{MONO_FONT}'; font-size: 14px; color: {ACCENT_MUTED}; letter-spacing: 0.2em; text-transform: uppercase;">BRAND ASSETS</span>
</div>
```

### Logos

```html
<div layer-name="Logos" style="display: flex; flex-direction: column; gap: 12px; padding: 32px 48px;">
  <span style="font-family: '{MONO_FONT}'; font-size: 13px; color: {SECTION_ACCENT}; letter-spacing: 0.15em; text-transform: uppercase;">LOGOS</span>
  <div style="display: flex; gap: 32px; flex-wrap: wrap;">
    <!-- Repeat per logo variant. Use local asset server for images. -->
    <div layer-name="logo-{variant}" style="display: flex; flex-direction: column; gap: 8px; align-items: center;">
      <div style="display: flex; align-items: center; justify-content: center; padding: 24px; background: {BG_SURFACE}; border: 1px solid {ACCENT_30}; border-radius: 8px; min-width: 200px; min-height: 100px;">
        <img src="http://localhost:29979/media/{ABSOLUTE_PATH}" style="max-width: 240px; max-height: 120px;">
      </div>
      <span style="font-family: '{MONO_FONT}'; font-size: 11px; color: {ACCENT_MUTED};">{Variant Label}</span>
    </div>
  </div>
</div>
```

### Icons

```html
<div layer-name="Icons" style="display: flex; flex-direction: column; gap: 12px; padding: 32px 48px;">
  <span style="font-family: '{MONO_FONT}'; font-size: 13px; color: {SECTION_ACCENT}; letter-spacing: 0.15em; text-transform: uppercase;">ICONS</span>
  <div style="display: flex; gap: 20px; flex-wrap: wrap;">
    <!-- Repeat per icon -->
    <div layer-name="icon-{name}" style="display: flex; flex-direction: column; gap: 6px; align-items: center;">
      <div style="display: flex; align-items: center; justify-content: center; width: 56px; height: 56px; background: {SURFACE_DARK}; border: 1px solid {ACCENT_30}; border-radius: 8px;">
        <img src="http://localhost:29979/media/{ABSOLUTE_PATH}" style="width: 32px; height: 32px;" />
      </div>
      <span style="font-family: '{MONO_FONT}'; font-size: 10px; color: {ACCENT_MUTED};">{icon-name}</span>
    </div>
  </div>
</div>
```

## Placeholder Key

| Placeholder | Source |
|---|---|
| `{PROJECT}` | Project name from DESIGN.md title |
| `{DISPLAY_FONT}` | Display/heading font family |
| `{MONO_FONT}` | Chrome/technical mono font family |
| `{UI_FONT}` | UI font family |
| `{TEXT_PRIMARY}` | Primary text color (usually white/off-white) |
| `{ACCENT_MUTED}` | Muted accent (e.g., brand accent at 50-65% opacity) |
| `{ACCENT_FULL}` | Full accent color |
| `{ACCENT_30}` | Accent at 30% opacity (card borders) |
| `{SECTION_ACCENT}` | Section header accent color |
| `{SURFACE}` | Dark or light surface for containers (from brand bg) |
| `{BG}` | Artboard background color |

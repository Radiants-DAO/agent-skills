# Radiants Design QA Checklist

- Imports: shared UI uses Radiants primitives where appropriate.
- Tokens: no unnecessary hardcoded hex colors, arbitrary radii, arbitrary spacing, or one-off shadows.
- Layout: fixed-format regions use stable dimensions, `min-h-0`, explicit overflow, and responsive constraints.
- Typography: type scale matches surface density; text does not overflow compact controls.
- Controls: buttons, toggles, switches, inputs, tabs, menus, and icon buttons use familiar affordances.
- AppWindow: toolbar, scroll body, resize behavior, and mobile fullscreen path remain coherent.
- Overlays: closed overlays do not trap focus; popovers/dialogs fit viewport bounds.
- Dark mode: local overrides do not break semantic tokens or contrast.
- Screenshots: visual changes have current screenshot or live-browser evidence when possible.
- Tests: focused tests cover changed behavior; broader build/test gates run when shared contracts changed.


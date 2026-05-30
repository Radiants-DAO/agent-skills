# RadOS App Checklist

- Catalog: app id, route/hash behavior, title, icon, default size, resize behavior, category, desktop/start menu placement.
- Component: receives the expected app props, uses stable `h-full min-h-0` layout, separates toolbar from scroll body.
- Shell: works in desktop AppWindow and mobile fullscreen topmost-app path.
- State: follows existing store slices and persistence boundaries.
- Data: fixtures live in the local mock-data pattern when real data is unavailable.
- UI: uses Radiants primitives, semantic tokens, icon runtime, and predictable responsive layout.
- Accessibility: icon buttons have labels or tooltips; focus is not trapped in hidden overlays.
- Tests: add focused unit/component tests for behavior and layout invariants.
- Evidence: run focused tests and visually inspect changed routes when UI changed.


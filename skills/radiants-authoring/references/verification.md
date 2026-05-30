# Radiants Verification

Use the repo's own commands. Typical gates:

```bash
pnpm test
pnpm build
```

For focused changes, prefer targeted tests first, then broader gates when the change touches shared primitives, package exports, global CSS, layout shell behavior, or public APIs.

For visual changes:

1. Start or reuse the local preview server according to the repo instructions.
2. Open the changed route or component state.
3. Check desktop and mobile viewports when the surface is responsive.
4. Verify no blank canvas, clipped text, overlapping UI, broken icon, or unexpected scroll trap.
5. Report commands, screenshots or visual inspection method, and remaining risk.


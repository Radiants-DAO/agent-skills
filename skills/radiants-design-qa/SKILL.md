---
name: radiants-design-qa
description: Review Radiants, RDNA, and RadOS UI changes for semantic token use, pixel corners, typography, layout stability, AppWindow behavior, mobile behavior, dark mode, screenshots, and focused test evidence. Use before merge readiness or when auditing design-system compliance.
---

# Radiants Design QA

Use this skill when reviewing a Radiants/RDNA/RadOS UI change, preparing merge readiness, or auditing design-system consistency. This skill evaluates current implementation and evidence; it does not redesign the product.

## Workflow

1. Identify the changed surface, route, component family, viewport set, and expected user workflow.
2. Inspect source for semantic tokens, typography, spacing, pixel corners, AppWindow chrome, overlays, focus states, dark mode, and responsive behavior.
3. Run focused static or test commands from the repo instructions.
4. Inspect the live surface when visible UI changed. Use screenshots when available.
5. Report findings with file pointers, command results, visual evidence, and residual risk.

## References

- `references/qa-checklist.md`: concise QA pass list.

## Guardrails

- Do not treat generated proposals as evidence of implemented quality.
- Do not claim readiness if the route cannot be opened and no screenshot evidence exists.
- Do not mutate product code from a review-only QA task unless the user asks for fixes.
- Prefer high-signal findings over broad aesthetic commentary.


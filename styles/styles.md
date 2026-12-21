---
status: stable
---

# Styles

Styles are reusable behavioral recommendations for AI agents. Roles define responsibility, modes define the purpose and mandatory conditions of the current work, and styles guide how the work is carried out.

## Official styles

- [Double](./double.md) (`double`) — the default style for all machines. It favors clear, concrete, proportionate communication and practical next steps.
- [Precise Reproducible Plan](./precise-reproducible-plan.md) (`precise-repr-plan`) — a style for Machine of Goals plans that must support repeatable execution and independent verification from the goal and plan alone.

## Selecting a style

Each style declares a stable `id` in its frontmatter. Project rules can select a style for a machine or role. An explicit style on a plan takes precedence for that plan. A selected style replaces the default recommendations; styles are not merged.

## Release inventory

[`manifest.json`](./manifest.json) records the version and hashes of the official style files. Personal styles belong in the user's global `styles/custom/` catalog and are not part of this repository's official library.

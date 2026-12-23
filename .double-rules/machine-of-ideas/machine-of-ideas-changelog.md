---
id: machine-of-ideas-changelog
kind: knowledge-artifact
status: stable
produced-by: machine-of-knowledge/knowledge-extraction-agent
double-repository: https://github.com/densclub-rs/double
project-repository: https://github.com/densclub-rs/double
interaction-language: ru
artifact-language: en
type: static
access: free-of-charge
value-type: text
observed-at: 2026-12-20
ttl: one month
derived-from:
  - user-approved cross-machine style contract refactoring on 2026-11-23
  - .double-rules/machine-of-ideas/machine-of-ideas-version.md
  - knowledge/machine-version-and-changelog-locations/machine-version-and-changelog-locations.md
  - git history and local annotated machine tags inspected on 2026-10-28
---

# machine-of-ideas Changelog

## Description

Changes recorded for the `machine-of-ideas` module.

## Value

### 0.2.14 — 2026-12-20

- Resolve styles by ID and return to the applicable project rules when starting independent idea work.

### 0.2.13 — 2026-12-19

- Link each confirmed immediate sub-idea from its parent idea and keep the link current when the sub-idea moves, changes parent, or becomes independent.

### 0.2.12 — 2026-12-18

- Give each concept and principle one readable heading, record its stable ID separately, and update incoming links when the heading changes.

### 0.2.11 — 2026-12-05

- Advance an idea and its existing artifacts to release-candidate when concepts are recorded and to stable when principles are recorded.
- Give new sub-ideas, concepts, and principles the maturity already reached by their root idea. Revisiting an earlier step preserves that maturity.

### 0.2.10 — 2026-11-23

- Separate role and mode obligations from behavioral recommendations in the shared default style.
- Select and refresh one style through project rules, with automatic default-style fallback when unavailable.
- Preserve Double and project repository metadata in produced artifacts.

### 0.2.9 — 2026-11-22

- Start Idea Capture in brainstorm by default and offer other modes as optional switches in the first reply.
- Use an explicitly requested mode and continue the idea discussion in the same reply.

### 0.2.9-rc — 2026-11-16

- Export an idea with its existing concepts and principles as a Double ZIP package.
- Preserve source artifacts and report missing development materials before export.

### 0.2.8 — 2026-11-05

- Name generated idea documents by their idea title.
- Use `<Idea title>: Concepts` and `<Idea title>: Principles` for derived documents.
- Remove “Artifact” from the leading template and generated-document headings.
- Remove answered questions from question sections after integrating their answers.

### 0.2.8-rc — 2026-11-05

- Name generated idea documents by their idea title.
- Use `<Idea title>: Concepts` and `<Idea title>: Principles` for derived documents.
- Remove “Artifact” from the leading template and generated-document headings.
- Remove answered questions from question sections after integrating their answers.

### 0.2.7 — 2026-11-04

- Load applicable project and group knowledge from three directory levels.
- Prefer the nearest usable whole knowledge item and silently skip unusable rules.
- Keep release version checks strict and reproducible.

### 0.2.6 — 2026-10-29

- Load project-owned common and Machine of Ideas rules before starting work.
- Recognize project-level facts, settings, versions and history as project context under `.double-rules/`.
- Honor project-configured idea catalog settings and retain `ideas/` as the default.
- Prefer project-defined version knowledge and use the historical path when no project source exists.
- Preserve project rules during machine installation and updates without including them in machine archives.

### 0.2.5 — 2026-10-14

- Use permitted structured choices for mode, target, review scope and workflow transitions.
- Require an explicit response before dependent actions, preserving existing approval and free-form clarification.
- Fall back to another permitted interface when the preferred question tool is unavailable.

---
id: markdown-navigation
kind: knowledge-artifact
status: stable
type: static
access: free-of-charge
value-type: text
interaction-language: ru
artifact-language: en
observed-at: 2026-12-18
derived-from:
  - Project owner's confirmation after testing source navigation in Obsidian
---

# Readable Markdown headings and links

## Value

Give each section one readable Markdown heading. For example, write `## General Considerations`; do not precede it with a slug heading or repeat the title in bold. Keep machine IDs in metadata or a separate ID field. A stage number may be part of its readable title.

Link whole files by relative path without a fragment. For sections and subsections, use the exact, unique heading text with spaces encoded as `%20`: `[Overview](#General%20Considerations)` within a note or `[Folder notes](./plan.md#S03.1:%20Folder%20notes)` across notes. After a rename, update incoming links and verify that they open the intended section. Generate HTML anchors and compatibility aliases during site publication.

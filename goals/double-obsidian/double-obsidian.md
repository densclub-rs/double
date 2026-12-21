---
id: double-obsidian
kind: goal-artifact
status: release-candidate
template-id: goal-template
project-id: double
produced-by: machine-of-goals/goal-formulation-agent
double-repository: https://github.com/densclub-rs/double
project-repository: https://github.com/densclub-rs/double
owner-id: densclub-rs
interaction-language: ru
artifact-language: en
derived-from:
  - double-documentation
  - user-request-2026-12-08-double-obsidian
  - user-clarification-2026-12-09-publication-scope
---

# Goal: Double in Obsidian

## 1. Summary

Double contributors can work with project documents in Obsidian and maintain the plugins that support that work. Readers can explore the project's digital garden as a locally served Quartz site. The same build can supply other publication targets.

## 2. Subject of the Goal

Contributors maintain Double documents, the links between them, and the Obsidian plugins they use for project tasks. Readers use those links to discover related material and understand a document in context.

## 3. Motivation

The [Double Documentation idea](../../ideas/double-documentation/double-documentation.md) starts with a real editorial decision. For example, a contributor discovers a missing condition in an existing note and corrects it. This goal applies that idea to Double itself. The contributor should be able to find the right note in Obsidian, make the correction, and verify what a reader sees in the published garden.

## 4. Current State

On 2026-12-19, Obsidian 1.15.1 in Double had Graph and Sync enabled. The saved global graph search can reflect temporary exploration. Use the [graph setup stage](./plan.md#S01.3:%20Filter%20and%20Color%20the%20Graph) to restore the designed filter. Sync activation alone does not confirm a remote connection.

Double already has linked Markdown documents. For example, the documentation idea links to its [concepts](../../ideas/double-documentation/double-documentation-concepts.md) and [principles](../../ideas/double-documentation/double-documentation-principles.md). These give the project an existing set of relationships against which to check navigation.

The [project overview](../../Double.md) links to the installation instructions in the [README](../../README.md#Installation). Both root documents have the frontmatter status `stable`.

## 5. Target State

Each subgoal selected by the goal owner reaches its target state.

## 6. Success Criteria

- A contributor can verify a maintained Obsidian plugin by performing the Double task it supports and checking the result.
- Readers can reach both root documents and every published idea, goal, knowledge document, and contributor page through the garden’s navigation.
- Every eligible document appears in the local publication. Drafts are absent from the generated pages and graph.
- In the locally served garden, every internal link between published documents opens the intended page and, where specified, the intended heading or anchor. Navigation exposes no dead links to documents excluded by status.
- Links to documents outside the garden open their ordinary external URLs. Those documents stay outside the published collection and its graph.
- Obsidian and the published graph use the Double node palette: concepts and principles have distinct blue hues close to the goal color, knowledge nodes are leaf green, and other artifact types retain their assigned colors. The graph reflects links across the whole published collection, and selecting a document opens its published page.
- A contributor can inspect an edit in a local build before it reaches `main`.

## 7. Constraints

Obsidian is the authoring environment and Quartz generates the garden using the base URL of the selected target. The publication status rule admits only `release-candidate` and `stable`. The same rule applies to both root documents.

## 8. Resources

The two root documents and the Markdown files under `ideas/`, `goals/`, `knowledge/`, and `people/` provide the source inventory. Their status fields and internal links define the pages and relationships to verify.

## 9. Open Questions

None.

## 10. Boundaries / Non-Goals

This goal covers the Double project. Applying the same documentation practice to a second project belongs to the broader source idea.

## 11. Goals Artifacts

Subgoals: [local publication](./local-publication/local-publication.md), [GitHub Pages publication](./github-pages/github-pages.md), [plugin maintenance subgoal](./plugin-maintenance/plugin-maintenance.md).

The [path options](./path-options.md) compare two ways to publish the garden.

| Branch | Review revision | Plan |
| --- | --- | --- |
| staging | 33 | [Work with Double in Obsidian](./plan.md) |

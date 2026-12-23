---
id: local-publication
kind: goal-artifact
status: draft
template-id: goal-template
project-id: double
produced-by: machine-of-goals/goal-formulation-agent
double-repository: https://github.com/densclub-rs/double
project-repository: https://github.com/densclub-rs/double
owner-id: densclub-rs
interaction-language: ru
artifact-language: en
parent-goal-id: double-obsidian
parent-goal-directory: goals/double-obsidian
subgoal-directory: goals/double-obsidian/local-publication
derived-from:
  - ../double-obsidian.md
  - user-request-2026-12-09-local-documentation-review
---

# Goal: Publish the Double Garden Locally

## 1. Summary

A contributor can open the Quartz garden in a browser on their own computer and review current documentation edits before committing them. Parent goal: [Double in Obsidian](../double-obsidian.md).

## 2. Subject of the Goal

A contributor reviewing the rendered documentation from their working tree.

## 3. Motivation

An edit can look correct in Obsidian while its rendered link, image or graph connection leads somewhere unexpected. A local publication lets the author check what a reader will see and immediately try a correction.

## 4. Current State

On 2026-12-21 the owner accepted the local preview at `http://127.0.0.1:8080/`. The [garden CLI](../../../scripts/double-garden/README.md) implements the [shared publication path](../path-options.md#3.1%20Build%20from%20a%20generated%20content%20directory). Each build resolves the latest stable Quartz release. The macOS arm64 check used Node.js 26.15.0 and npm 11.21.3.

The accepted Graph View configuration shows the full graph on `Double.md`; the inline and expanded graphs on other pages use depth 1. The current-page node uses amber `#d97706`, scoped to Graph View; the `Double.md` root remains gold. Node categories mirror the Obsidian palette, including separate blue hues for concept and principle artifacts and leaf green `#78C98B` for knowledge nodes. Two publication palettes are available: `cool` preserves the earlier white-and-teal appearance; `warm` uses an ivory background and terracotta accents and is the default. The latest inventory check found 76 documents, 5 navigation entries, 278 graph edges, 2,856 fragments, 174 external links and 7 media files with no discrepancies. Chromium verified the current-page highlight, plugin selection, search and global-graph navigation. A disposable build under `/double/` showed two successive uncommitted edits and removed the draft from the content index. Its former URL served a folder listing without the draft text.

## 5. Target State

From the repository checkout, a contributor can use a documented command to rebuild and serve the garden at a local URL. After another edit, they can refresh the publication and review the result in the browser.

## 6. Success Criteria

- A contributor can follow the link to the [plugin maintenance goal](../plugin-maintenance/plugin-maintenance.md#Plugin%20selection) and review its working-tree contents in the browser.
- The local page shows a saved, uncommitted edit to an eligible document. Rebuilding after a correction displays the new text.
- The home page displays `Double.md` rather than an automatically generated file list. Every eligible document is reachable through navigation. Every page has a visible Graph View in a light, modern responsive layout. The home graph is unlimited; both graphs on other pages use depth 1; knowledge nodes are green, and the current page's node is highlighted in amber. The contributor can choose either the `cool` or `warm` palette when building or previewing. Internal links and fragments open their intended targets, referenced media load, and graph nodes open the corresponding local pages.
- The local inventory matches the shared build rules. Drafts and excluded documents stay outside the pages, search and graph. External links retain their external destinations.
- The local URL, inventory check results and a browser observation of the edited page and graph establish the outcome.

## 7. Constraints

Use the shared staging, build and verification rules with a local base URL. Reviewing working-tree changes requires neither a push nor a hosted deployment.

## 8. Resources

The repository checkout, Obsidian, the shared Quartz build and a browser provide the review environment.

## 9. Open Questions

None.

## 10. Boundaries / Non-Goals

This subgoal owns serving and checking the site locally. The [GitHub Pages subgoal](../github-pages/github-pages.md) owns deployment from main and checks at the public address.

## 11. Goals Artifacts

The owner selects local publication at [S02.2](../plan.md#S02.2:%20Publish%20Locally).

| Branch | Review revision | Plan |
| --- | --- | --- |
| quartz | 8 | [Build and verify the local garden](./plan.md) |

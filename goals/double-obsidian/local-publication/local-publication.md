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

<a id="local-publication"></a>

# Goal: Publish the Double Garden Locally

## 1. Summary

A contributor can open the Quartz garden in a browser on their own computer and review current documentation edits before committing them. Parent goal: [Double in Obsidian](../double-obsidian.md#double-obsidian).

## 2. Subject of the Goal

A contributor reviewing the rendered documentation from their working tree.

## 3. Motivation

An edit can look correct in Obsidian while its rendered link, image or graph connection leads somewhere unexpected. A local publication lets the author check what a reader will see and immediately try a correction.

## 4. Current State

The [shared publication path](../path-options.md#staging) describes how to build and check the local site from the working tree.

## 5. Target State

From the repository checkout, a contributor can use a documented command to rebuild and serve the garden at a local URL. After another edit, they can refresh the publication and review the result in the browser.

## 6. Success Criteria

- A contributor can follow the link from section 11 of the plugin maintenance subgoal to the [plugin catalog](../plugin-maintenance/plugin-catalog.md#plugin-catalog) and review its working-tree contents in the browser.
- The local page shows a saved, uncommitted edit to an eligible document. Rebuilding after a correction displays the new text.
- From the local home page, every eligible document is reachable. Internal links and fragments open their intended targets, referenced media load, and graph nodes open the corresponding local pages.
- The local inventory matches the shared build rules. Drafts and excluded documents stay outside the pages, search and graph. External links retain their external destinations.
- The local URL, inventory check results and a browser observation of the edited page and graph establish the outcome.

## 7. Constraints

Use the shared staging, build and verification rules with a local base URL. Reviewing working-tree changes requires neither a push nor a hosted deployment.

## 8. Resources

The repository checkout, Obsidian, the shared Quartz build and a browser provide the review environment.

## 9. Open Questions

None.

## 10. Boundaries / Non-Goals

This subgoal owns serving and checking the site locally. The [GitHub Pages subgoal](../github-pages/github-pages.md#github-pages) owns deployment from main and checks at the public address.

## 11. Goals Artifacts

The owner selects local publication at [S02.2](../plan.md#stage-s02-2).

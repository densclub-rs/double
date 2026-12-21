---
id: github-pages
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
subgoal-directory: goals/double-obsidian/github-pages
derived-from:
  - ../double-obsidian.md
  - user-request-2026-12-09-separate-publication-targets
---

# Goal: Publish the Double Garden on GitHub Pages

## 1. Summary

Publish the Quartz garden from the Double repository’s main branch. Readers can open the deployed site and navigate the same documents and relationships as in a local build of that revision. Parent goal: [Double in Obsidian](../double-obsidian.md).

## 2. Subject of the Goal

Double contributors publish the garden for readers who access it through GitHub Pages.

## 3. Motivation

Readers need a public address for the documentation. A separate publication goal gives deployment its own entry conditions, checks and outcome.

## 4. Current State

On 2026-12-21 [Actions run 50861683648](https://github.com/densclub-rs/double/actions/runs/50861683648) published [14c282f](https://github.com/densclub-rs/double/commit/14c282f928b581f6056820a99b3d816ff5c65f5d) to the [Double garden](https://densclub-rs.github.io/double/). The live content index matched the checked artifact byte for byte. The inventory contained 75 documents, 6 navigation entries, 271 graph edges and 7 media files. Chromium verified the README link, plugin selection and assessments, search, and a global graph transition to Concept Extraction.

A clean checkout passed the prefix check, and a disposable copy missing a referenced image failed it. A simulated stale commit skipped deployment. The initial live checker misclassified absolute links to the site's own domain; respecting Quartz's external link classification resolved all three discrepancies in the test copy.

## 5. Target State

GitHub Actions builds the garden on pushes to `main` using the `warm` palette, checks the exact revision and deploys the checked artifact. A manual workflow dispatch can select `warm` or the earlier `cool` palette. The deployment record identifies the commit, workflow run, selected palette and public URL.

## 6. Success Criteria

- Readers can open the [plugin selection](../plugin-maintenance/plugin-maintenance.md#Plugin%20selection) in the plugin maintenance goal and see the entries and user assessments recorded in the deployed main commit.
- The live inventory matches the local build of the same main commit. Drafts and excluded documents stay outside the pages, search and graph.
- The automatic push deployment uses `warm`; an authorized manual dispatch can publish either supported palette. The deployed palette matches the selected workflow input.
- Knowledge nodes use the same leaf-green color (`#78C98B`) as the Obsidian graph; concepts and principles retain their distinct blue hues.
- All published pages, media, internal links and fragments resolve under the deployed base path. The graph opens its document nodes, and external links preserve their URLs.
- A published edit is visible at the live address. Failed checks prevent deployment, and an older run cannot overwrite a newer publication.

## 7. Constraints

Use the shared build with the GitHub Pages base URL and the parent’s publication rules. Deploy from main.

## 8. Resources

The [shared publication path](../path-options.md#3.1%20Build%20from%20a%20generated%20content%20directory), the project repository, GitHub Actions and GitHub Pages provide the inputs. Live checks and the deployment record provide evidence of completion.

## 9. Open Questions

None.

## 10. Boundaries / Non-Goals

This subgoal owns GitHub Pages deployment and verification. The parent owns Obsidian authoring, content selection and graph generation. The [local publication subgoal](../local-publication/local-publication.md) owns browser review of working-tree changes. GitLab Pages is a possible separate publication target.

## 11. Goals Artifacts

The [Double in Obsidian plan](../plan.md) delegates GitHub Pages publication to this subgoal at stage S02.3.

| Branch | Review revision | Plan |
| --- | --- | --- |
| actions | 5 | [Publish and verify the Double garden on GitHub Pages](./plan.md) |

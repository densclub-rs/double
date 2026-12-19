---
id: folder-notes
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
parent-goal-id: plugin-maintenance
parent-goal-directory: goals/double-obsidian/plugin-maintenance
subgoal-directory: goals/double-obsidian/plugin-maintenance/folder-notes
derived-from:
  - ../plugin-maintenance.md
---

# Goal: Open a Folder’s Existing Note in Obsidian

## 1. Summary

Contributors open an artifact directly from its folder in File Explorer. Parent goal: [Maintain Obsidian Plugins](../plugin-maintenance.md).

## 2. Subject of the Goal

Contributors navigating project folders that contain a Markdown note named after the folder.

## 3. Motivation

A goal directory contains plans and supporting documents. Clicking the directory should take the reader straight to the goal.

## 4. Current State

The owner confirmed the behavior in Double on 2026-12-17. The [maintenance goal](../plugin-maintenance.md#User%20assessments) records the feedback in English.

## 5. Target State

A single click on a folder name opens its existing same-name note. The folder remains expandable, and the note has no duplicate entry in File Explorer.

## 6. Success Criteria

- Clicking the name of folder `X` opens the file `X/X.md` in that directory.
- The disclosure arrow still exposes the supporting files.
- Navigation creates no notes and leaves the existing files intact.

## 7. Constraints

Preserve project paths and unrelated vault settings. Keep automatic note creation disabled.

## 8. Resources

[Folder notes documentation](https://lostpaul.github.io/obsidian-folder-notes/) and the [Double sample note](../../double-obsidian.md).

## 9. Open Questions

None.

## 10. Boundaries / Non-Goals

Graph nodes, folder restructuring and bulk creation of index notes are outside this goal.

## 11. Goals Artifacts

| Branch | Review revision | Plan |
| --- | --- | --- |
| existing-notes | 7 | [Configure Folder notes](./plan.md) |

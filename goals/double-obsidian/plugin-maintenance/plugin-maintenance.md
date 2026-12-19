---
id: plugin-maintenance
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
parent-goal-id: double-obsidian
parent-goal-directory: goals/double-obsidian
subgoal-directory: goals/double-obsidian/plugin-maintenance
derived-from:
  - ../double-obsidian.md
  - user-request-2026-12-09-plugin-maintenance
---

# Goal: Maintain Obsidian Plugins for Double

## 1. Summary

Contributors can keep the Obsidian plugins that Double relies on usable as the project, Obsidian and the plugins evolve. Parent goal: [Double in Obsidian](../double-obsidian.md).

## 2. Subject of the Goal

The contributors who use and maintain plugins for work on Double in Obsidian.

## 3. Motivation

When a plugin changes, a maintainer needs to know which Double task depends on it and how to tell whether that task still works.

## 4. Current State

Folder notes is the first selected plugin. The owner confirmed folder navigation on 2026-12-17. Graph extensions and AI chat remain candidates in the catalog.

## 5. Target State

Contributors can achieve and verify the target states of the selected plugin subgoals. The publishable catalog connects each selection to its goal, reusable plan and dated user assessments.

## 6. Success Criteria

- Each selected plugin has a linked subgoal and plan. Candidates can be evaluated without creating a subgoal.
- A maintainer can apply the plan to another vault by supplying its identity and a representative task.
- Each assessment identifies the task, relevant settings, observed result and user verdict. Previous assessments remain available after updates or removal.

## 7. Constraints

Maintenance checks must exercise the plugin in the context of the Double task it supports.

## 8. Resources

The Double vault, a representative project document or task, and the selected plugin’s documentation or source.

## 9. Open Questions

None. Candidate-specific questions remain in the catalog.

## 10. Boundaries / Non-Goals

This subgoal covers plugins used inside Obsidian. Garden builds, renderer plugins and publication targets belong to the publication workstream.

## 11. Goals Artifacts

The [Obsidian plugin catalog](./plugin-catalog.md) is the maintained deliverable of this subgoal. It is published in the digital garden under the project’s document status rule.

Subgoals: [Folder notes](./folder-notes/folder-notes.md).

| Branch | Review revision | Plan |
| --- | --- | --- |
| catalog | 8 | [Maintain the selected plugins](./plan.md) |

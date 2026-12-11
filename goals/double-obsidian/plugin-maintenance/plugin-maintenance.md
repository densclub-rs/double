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

<a id="plugin-maintenance"></a>

# Goal: Maintain Obsidian Plugins for Double

## 1. Summary

Contributors can keep the Obsidian plugins that Double relies on usable as the project, Obsidian and the plugins evolve. Parent goal: [Double in Obsidian](../double-obsidian.md#double-obsidian).

## 2. Subject of the Goal

The contributors who use and maintain plugins for work on Double in Obsidian.

## 3. Motivation

When a plugin changes, a maintainer needs to know which Double task depends on it and how to tell whether that task still works.

## 4. Current State

The first two tasks are navigating relationships between Double artifacts and invoking Double skills from a chat inside Obsidian.

## 5. Target State

Contributors maintain a publishable catalog of plugin descriptions, selection decisions and user assessments across maintenance cycles. For each plugin in scope, a contributor can identify its purpose in Double, the version and settings used, and a representative task that exercises it. A maintainer can evaluate an update against that task and record which version works.

## 6. Success Criteria

- A contributor can configure a plugin in scope and complete its documented task in a Double vault.
- A contributor can navigate linked Double artifacts in the vault graph and invoke an existing project skill from a chat alongside an open note. Record the agent and adapter used for the chat check.
- After a plugin change, the maintainer can reproduce the check and identify the plugin and Obsidian versions associated with the result.

## 7. Constraints

Maintenance checks must exercise the plugin in the context of the Double task it supports.

## 8. Resources

The Double vault, a representative project document or task, and the selected plugin’s documentation or source.

## 9. Open Questions

None. The user trial for Extended Graph addresses the remaining graph question in the catalog.

## 10. Boundaries / Non-Goals

This subgoal covers plugins used inside Obsidian. Garden builds, renderer plugins and publication targets belong to the publication workstream.

## 11. Goals Artifacts

The [Obsidian plugin catalog](./plugin-catalog.md#plugin-catalog) is the maintained deliverable of this subgoal. It is published in the digital garden under the project’s document status rule.

| Branch | Review revision | Plan |
| --- | --- | --- |
| catalog | 1 | [Maintain the selected plugins](./plan.md#upkeep) |

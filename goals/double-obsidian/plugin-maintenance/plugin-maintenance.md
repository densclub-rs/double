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

### Plugin selection

On 2026-12-19 the Double vault listed Folder notes 1.8.28, Folders to Graph 1.2.0 and Agent Client 0.13.3 as enabled. Their documented configuration fields matched the Double profile; user checks are recorded below.

Keep candidates here until selected. Retain removed entries and their assessments.

| Plugin | Selection | Purpose and user check |
| --- | --- | --- |
| [Graph view](https://obsidian.md/help/plugins/graph) (core, `graph`) | Proposed | Navigate the whole vault and the neighborhood of a note. Open the garden goal, follow its links to the plan and publication subgoals, then return to the global graph. Try coloring groups by project directory. |
| [Agent Client](https://github.com/RAIT-09/obsidian-agent-client) (community, `agent-client`) | Selected · [Goal](./agent-client/agent-client.md) · [Plan](./agent-client/plan.md) | Start OpenCode or Codex at the repository root, mention this goal and invoke machine-of-goals. Verify the skill call and the actual plan ID, branch and revision. |
| [Extended Graph](https://github.com/ElsaTam/obsidian-extended-graph) (community) | Optional candidate | Try filtering or styling graph nodes by kind and status. Record which recurring navigation question this answers beyond the core graph. Check separately whether relationships stored only as artifact IDs appear as edges. |
| [Folder notes](https://community.obsidian.md/plugins/folder-notes) (community, `folder-notes`, LostPaul) | Selected · [Goal](./folder-notes/folder-notes.md) · [Plan](./folder-notes/plan.md) | Click a folder name in File Explorer to open its existing same-name note. See the [configuration and check](./folder-notes/plan.md#S02:%20Configure%20and%20Check%20Navigation). |
| [Folders to Graph](https://community.obsidian.md/plugins/folders2graph) (community, `folders2graph`) | Selected · [Configuration](./plan.md#S03.2:%20Folders%20to%20Graph) | Show repository folders as nodes. From the goals folder, follow the double-obsidian and plugin-maintenance folders to this goal. Check that sibling subgoals are visible in the same tree. |
| [Properties to Graph](https://github.com/clintjb/Properties-To-Graph) (community) | Proposed | Group artifacts by virtual nodes for frontmatter values. Try `kind` to find goals and ideas, then `produced-by` to identify the producing agent. For machine-level navigation, check whether different agents under the same machine can share a node that opens the machine document. This last behavior needs verification. |

### User assessments

Append a dated assessment after the user tries a plugin. Keep earlier assessments after updates or changes in selection. Record all user feedback in English throughout the plugin maintenance artifacts. When translating, preserve the user's meaning, tone and any rating or reason they gave.

| Plugin | Date | Relevant settings | Task and observed result | User rating | User feedback |
| --- | --- | --- | --- | --- | --- |
| Folder notes | 2026-12-17 | `insideFolder`, `{{folder_name}}`, auto-create off | The user confirmed that clicking `goals/double-obsidian` opens `double-obsidian.md`. | Not rated | Yes, everything works. |
| Graph view / Folders to Graph | 2026-12-19 | Folder node color: `#A9C3D2` | The user confirmed that the direct links from Double in Obsidian to its subgoals are visible in the graph. | Not rated | Yes, I checked. I can see the links. |
| Agent Client | 2026-12-19 | OpenCode 2.5.1 via ACP; automatic permission approval off | The owner confirmed the `machine-of-goals` check worked in Obsidian on this goal. | Not rated | It works! |
| Agent Client | 2026-12-19 | Codex via `codex-acp` 2.16.1; existing ChatGPT login | The owner confirmed the `machine-of-goals` check worked in the Codex chat on this goal. | Not rated | It works. |

## 5. Target State

Contributors can achieve and verify the target states of the selected plugin subgoals. This goal connects each selection to its goal, reusable plan and dated user assessments.

## 6. Success Criteria

- Each selected plugin has a linked subgoal and plan. Candidates can be evaluated without creating a subgoal.
- A maintainer can apply the plan to another vault by supplying its identity and a representative task.
- Each assessment identifies the task, relevant settings, observed result and user verdict. Previous assessments remain available after updates or removal.

## 7. Constraints

Maintenance checks must exercise the plugin in the context of the Double task it supports.

## 8. Resources

The Double vault, a representative project document or task, and the selected plugin’s documentation or source.

## 9. Open Questions

None. Candidate-specific questions remain in the plugin selection above.

## 10. Boundaries / Non-Goals

This subgoal covers plugins used inside Obsidian. Garden builds, renderer plugins and publication targets belong to the publication workstream.

## 11. Goals Artifacts

Subgoals: [Folder notes](./folder-notes/folder-notes.md) and [Project skills through Agent Client](./agent-client/agent-client.md).

| Branch | Review revision | Plan |
| --- | --- | --- |
| catalog | 12 | [Maintain the selected plugins](./plan.md) |

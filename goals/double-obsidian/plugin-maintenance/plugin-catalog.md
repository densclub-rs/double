---
status: release-candidate
---

# Double Obsidian plugin catalog

Use this catalog to select plugins and keep user assessments across maintenance cycles. Each entry describes the task that justifies keeping the plugin. Candidates stay here until selected. Each selected plugin links to its goal and reusable configuration plan. Selection or removal is an explicit decision for that entry. Retain removed entries and their feedback so the project can revisit the decision.

| Plugin | Selection | Purpose and user check |
| --- | --- | --- |
| [Graph view](https://obsidian.md/help/plugins/graph) (core, `graph`) | Proposed | Navigate the whole vault and the neighborhood of a note. Open the garden goal, follow its links to the plan and publication subgoals, then return to the global graph. Try coloring groups by project directory. |
| [Agent Client](https://github.com/RAIT-09/obsidian-agent-client) (community, `agent-client`) | Proposed | Use an authenticated agent in desktop Obsidian via ACP. Start a Codex session at the repository root, mention the goal and invoke machine-of-goals. Check that the agent loads the skill and reports the actual plan revision and review state. Record the agent and adapter used. |
| [Extended Graph](https://github.com/ElsaTam/obsidian-extended-graph) (community) | Optional candidate | Try filtering or styling graph nodes by kind and status. Record which recurring navigation question this answers beyond the core graph. Check separately whether relationships stored only as artifact IDs appear as edges. |
| [Folder notes](https://community.obsidian.md/plugins/folder-notes) (community, `folder-notes`, LostPaul) | Selected · [Goal](./folder-notes/folder-notes.md) · [Plan](./folder-notes/plan.md) | Click a folder name in File Explorer to open its existing same-name note. See the [configuration and check](./folder-notes/plan.md#S02:%20Configure%20and%20Check%20Navigation). |
| [Folders to Graph](https://community.obsidian.md/plugins/folders2graph) (community, `folders2graph`) | Proposed | Show repository folders as nodes. From the goals folder, follow the double-obsidian and plugin-maintenance folders to this catalog. Check that sibling subgoals are visible in the same tree. |
| [Properties to Graph](https://github.com/clintjb/Properties-To-Graph) (community) | Proposed | Group artifacts by virtual nodes for frontmatter values. Try `kind` to find goals and ideas, then `produced-by` to identify the producing agent. For machine-level navigation, check whether different agents under the same machine can share a node that opens the machine document. This last behavior needs verification. |

## User assessments

Append a dated assessment after the user tries a plugin. Keep earlier assessments after updates or changes in selection. Record the user's own verdict or rating and the reason in their words.

| Plugin | Date | Relevant settings | Task and observed result | User rating | User feedback |
| --- | --- | --- | --- | --- | --- |
| Folder notes | 2026-12-17 | `insideFolder`, `{{folder_name}}`, auto-create off | The user confirmed that clicking `goals/double-obsidian` opens `double-obsidian.md`. | Not rated | «да, всё работает» |

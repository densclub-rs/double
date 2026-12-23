---
id: upkeep
kind: plan-model
style: precise-repr-plan
status: release-candidate
template-id: plan-model-template
project-id: double
produced-by: machine-of-goals/plan-synthesis-agent
double-repository: https://github.com/densclub-rs/double
project-repository: https://github.com/densclub-rs/double
interaction-language: ru
artifact-language: en
goal-id: plugin-maintenance
branch: catalog
plan-revision: 12
derived-from:
  - ./plugin-maintenance.md
---

# Plan: Maintain Obsidian Plugins for Double / catalog

[Maintenance goal](./plugin-maintenance.md)

## Conditions

Enter with a functioning Obsidian CLI and an initialized Obsidian vault at the Double project root. The intended result is a selected plugin set in that vault and a durable user assessment of how it works for Double. A CLI inventory establishes installation state. The user's trial establishes usability.

## Selection and Control Boundaries

Start each maintenance cycle at S01. The maintenance goal preserves prior decisions and feedback. Searches can start with any user request, including tasks with no existing entry. Only explicitly selected changes apply to the project vault.

## Stages

♾️ marks stages repeated for each maintenance cycle.

| Stage | Type | Input | Output | Next |
| --- | --- | --- | --- | --- |
| [S01 Verify the Vault](#S01:%20Verify%20the%20Vault) | ♾️ | Project checkout and running Obsidian | Confirmed CLI and vault path | S02 |
| [S02 Find and Select Plugins](#S02:%20Find%20and%20Select%20Plugins) | ♾️ | User request and vault inventory | Recommendation and user decision | S03, refine or stop |
| 📦 [S03 Maintain Selected Plugins](#S03:%20Maintain%20Selected%20Plugins) | ♾️ | Selected operations | Verified plugin states | S04 |
| ↳ 🧩 [S03.1 Folder notes](#S03.1:%20Folder%20notes) | ♾️ | Selected folder navigation task | Verified Folder notes state | Return to S03 |
| ↳ 🧩 [S03.2 Folders to Graph](#S03.2:%20Folders%20to%20Graph) | ♾️ | Selected graph filtering task | Visible project folders and verified exclusions | Return to S03 |
| [S04 Collect User Feedback](#S04:%20Collect%20User%20Feedback) | ♾️ | Configured vault and representative tasks | User observations and ratings in the maintenance goal | End or revisit S02 |

## S01: Verify the Vault

Identify the vault before changing any plugin state.

### Input Conditions

#### S01-I01: Available environment

- The Obsidian CLI is available and the project directory is already initialized as a vault.

### Actions

- Use the CLI to confirm that the running desktop app responds, that the target vault resolves to the Double checkout, and that its plugin inventory is readable.

### Output Conditions

#### S01-O01: Confirmed target

- The verified vault path is the project root and its core and community plugins can be identified.

### Transitions

- Continue to S02 on a match. Stop and report a missing prerequisite or a different vault path.

## S02: Find and Select Plugins

Find a way to accomplish the user’s task in Obsidian. Keep the vault unchanged during discovery and selection.

### Input Conditions

#### S02-I01: User request and current inventory

- S01 identifies the vault and its installed plugins. The user describes a task, a limitation or a specific maintenance request. A plugin name is optional.

### Actions

1. **Define the check.** Translate the request into a concrete action and an observable result in the project. Clarify only constraints that affect the choice. For example, if the user wants folder nodes in the built-in graph, a separate tree view alone does not satisfy the request.
2. **Check existing options.** Inspect core features, installed plugins and their settings. Consult prior feedback if useful. For a specific update, reconfiguration, disable or removal request, confirm the plugin and intended outcome and skip the search unless the user needs a replacement.
3. **Search for candidates.** When the current setup falls short, search the Obsidian community plugin directory by task and related terms. Check each promising plugin’s documentation, repository and recent issues for supported behavior, maintenance activity and limitations. Include plugins not yet listed in the goal.
4. **Compare and recommend.** Present a short list with source links, how each option meets the check, relevant dependencies, file changes, external data transfers and any behavior that still needs testing. Recommend the best fit and explain the trade-offs. If no option meets the request, identify the gap.
5. **Confirm the decision.** Ask the user which option to pursue and what operation to perform unless already explicit. Keep selection separate from permission to install or change the vault.
6. **Prepare the selected work.** For each newly selected plugin, create a subgoal and reusable plan under `<plugin-id>/`, link the subgoal in section 11 of the maintenance goal and add its S03 substage. Reuse existing subgoals on later runs. In the maintenance goal, link selected entries to their goals and plans. Leave unselected candidates without subgoals.

### Output Conditions

#### S02-O01: Decision against the user’s task

- The user can see the proposed solution, the check that will demonstrate success and any unresolved limitations. Each approved change identifies the plugin, operation and corresponding subgoal.

### Transitions

- Continue to S03 only for explicitly authorized operations. If the user selected a plugin for later, stop after preparing its subgoal and plan.
- Repeat S02 when the user refines the request. If the existing setup suffices, no suitable option is found or the user declines changes, stop without modifying the vault.

## S03: Maintain Selected Plugins

Bring the named plugins to the selected state and verify the result.

### Input Conditions

#### S03-I01: Selected operations

- The target vault and the explicit operation for each affected plugin are known.

### Actions

- Run only the substages selected in S02, in the owner’s chosen order. Each plugin plan defines its settings and functional check.
- Inspect current state first. Use supported CLI commands to install, enable, disable or uninstall as appropriate. For an update, check the installed CLI’s capabilities and use Obsidian’s community plugin updater when needed. Built-in plugins can be enabled or disabled.
- As part of installing each plugin, apply the settings agreed for its Double task. For an existing plugin, compare its current settings with the agreed values and recheck them after an update. Reopen the plugin and exercise the configured behavior before requesting user feedback.
- Re-read inventory after each change. On a partial failure, identify the affected plugin and recheck its state before retrying.

### Output Conditions

#### S03-O01: Verified state

For enabled community plugins, `.obsidian/community-plugins.json` must contain each selected ID; ignore order and unrelated IDs. After disable or removal, the ID must be absent; use the installation inventory to distinguish those operations. For a core plugin, check its boolean in `.obsidian/core-plugins.json`.

- The inventory confirms the expected installation and activation state for each selected plugin. The effective settings match the agreed values for each configured plugin. Unresolved discrepancies are identified.

### Transitions

- Resolve discrepancies before treating an operation as successful. Continue to S04 to validate the resulting user experience.

### S03.1: Folder notes

Maintain [folder navigation](./folder-notes/folder-notes.md) for the selected vault.

#### Input Conditions

##### S03.1-I01: Selected operation

- S02 specifies a Folder notes operation and the owner identifies a folder with an existing same-name note.

#### Actions

- Follow the [Folder notes plan](./folder-notes/plan.md) with the verified vault and sample folder.

#### Output Conditions

##### S03.1-O01: Checked navigation

- The plugin state, settings and navigation result are available for S04. Report any failed check.

#### Transitions

- Return to S03 for remaining selections or proceed through S03 to S04.

### S03.2: Folders to Graph

Show the Double folder hierarchy without including tooling directories or synthetic parent-directory nodes.

#### Input Conditions

##### S03.2-I01: Selected vault and operation

- Confirm the Double vault and the selected operation for `folders2graph`.

#### Actions

- Verify the plugin is enabled. For an authorized configuration change, set `showFolderNodes: true`, `showHeadingNodes: false`, `folderFilterMode: exclude` and `folderFilterHideFiles: true`.
- Include `tests`, `scripts`, `.dist`, `_media`, `.double`, `.github` and `..` in `folderFilterList`. The `..` entry excludes synthetic branches generated from relative links such as `../../../tests`. Preserve unrelated settings.

#### Output Conditions

##### S03.2-O01: Filtered graph

Require `folders2graph` in `.obsidian/community-plugins.json`. Compare the following fields in `.obsidian/plugins/folders2graph/data.json`. Match scalar settings exactly; `folderFilterList` must contain the agreed exclusions in any order. Color and project directories below belong to Double and may differ elsewhere.

```json
{
  "showFolderNodes": true,
  "showHeadingNodes": false,
  "nodeColor": "#A9C3D2",
  "folderFilterMode": "exclude",
  "folderFilterHideFiles": true,
  "folderFilterList": [
    "tests",
    "scripts",
    ".dist",
    "_media",
    ".double",
    ".github",
    ".."
  ]
}
```

- Refresh the global graph and inspect its displayed node IDs. Check every path segment, including `..`, rather than only the first directory. None of the excluded segments should appear; `goals/double-obsidian` and its subgoal folders should remain visible.

#### Transitions

- Return to S03; use S04 for the owner's assessment of the graph.

## S04: Collect User Feedback

Have the user perform the corresponding Double task and assess the outcome.

### Input Conditions

#### S04-I01: Testable change

- The plugin state and representative user task are known. For removal, identify the workflow expected to remain usable.

### Actions

- Ask the user to perform the task and report what worked, what failed, and their assessment. Append the date, relevant settings, result, user feedback and any volunteered rating to the [maintenance goal](./plugin-maintenance.md#User%20assessments).

### Output Conditions

#### S04-O01: User assessment

- Each reviewed change has a user-supplied assessment tied to the tested configuration. Pending feedback stays visibly pending.

### Transitions

- End the cycle after feedback is recorded. If the user requests a change based on that feedback, return to S02.

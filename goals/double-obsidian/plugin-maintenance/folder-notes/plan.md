---
id: doorway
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
goal-id: folder-notes
branch: existing-notes
plan-revision: 7
derived-from:
  - ./folder-notes.md
---

# Plan: Open a Folder’s Existing Note in Obsidian / existing-notes

Goal: [Open a folder’s existing note](./folder-notes.md)

## Conditions

Use a running Obsidian Desktop with CLI access and community plugins allowed. Supply the registered vault ID, expected checkout path, selected operation and a sample folder containing an existing same-name Markdown file. In Double use `goals/double-obsidian/double-obsidian.md`. Substitute the target vault ID for `<vault-id>` in every command.

## Selection and Control Boundaries

Apply only the owner’s selected operation. Reuse the plan after updates or in another project by changing the vault and sample. Keep assessments in the calling project’s plugin maintenance goal.

## Stages

| Stage | Type | Input | Output | Next |
| --- | --- | --- | --- | --- |
| [S01 Check and Maintain Folder notes](#S01:%20Check%20and%20Maintain%20Folder%20notes) | ♾️ | Vault and operation | Verified plugin state | S02 |
| [S02 Configure and Check Navigation](#S02:%20Configure%20and%20Check%20Navigation) | ♾️ | Plugin state and sample | Navigation result | Return to caller |

## S01: Check and Maintain Folder notes

### Input Conditions

#### S01-I01: Selected target

- The vault, sample and requested operation are known.

### Actions

- Run `obsidian vault="<vault-id>" vault` and compare the resolved path with the checkout. Stop on a mismatch. Inspect `obsidian vault="<vault-id>" plugins filter=community` and the enabled switch in Community plugins.
- For installation, use `obsidian vault="<vault-id>" plugin:install id=folder-notes enable` if absent. If already installed, enable it when needed. For a check only, leave the state unchanged.
- For an update, record the current settings, then update Folder notes through Community plugins. For explicit disable or removal, use the corresponding control for Folder notes only. Preserve the Markdown files.

### Output Conditions

#### S01-O01: Verified plugin state

For enable or install-and-enable, `.obsidian/community-plugins.json` must contain `folder-notes`; for disable or removal it must not. Other entries are independent.

- Repeat the inventory and enabled-state check.

### Transitions

- Continue to S02 when the requested state matches. Otherwise report the discrepancy to the caller.

## S02: Configure and Check Navigation

### Input Conditions

#### S02-I01: Known state and sample

- S01 verified the requested state. The sample file exists at its original path.

### Actions

- After disable or removal, verify the original note opens directly and skip configuration.
- For an active plugin, compare Folder notes settings with the table below. These keys come from `.obsidian/plugins/folder-notes/data.json`. Use the plugin settings UI to adjust only differing values within the selected operation. For a check only, report differences. If a key has changed, verify its meaning before applying it.

| Setting | Value | Purpose |
| --- | --- | --- |
| `storageLocation` | `insideFolder` | Look inside the clicked directory. |
| `folderNoteName`, `newFolderNoteName` | `{{folder_name}}` | Match the directory name. |
| `folderNoteType` | `.md` | Use Markdown. |
| `hideFolderNote` | `true` | Hide the duplicate file entry. |
| `autoCreate`, `autoCreateForFiles`, `autoCreateForAttachmentFolder` | `false` | Keep automatic creation off. |

- Open a different note, then click the sample folder name without modifiers. Verify the opened path. Use the arrow to expand the folder and check that supporting files remain accessible without a duplicate note entry.

### Output Conditions

#### S02-O01: Navigation result

For the active plugin, compare these fields in `.obsidian/plugins/folder-notes/data.json` by key. Preserve unrelated settings.

```json
{
  "storageLocation": "insideFolder",
  "folderNoteName": "{{folder_name}}",
  "newFolderNoteName": "{{folder_name}}",
  "folderNoteType": ".md",
  "hideFolderNote": true,
  "autoCreate": false,
  "autoCreateForFiles": false,
  "autoCreateForAttachmentFolder": false
}
```

Click a folder without a same-name note as well: no new note should appear.

- Record the observed path, effective settings and any discrepancies. Confirm that the original note remains intact and no extra note appeared.

### Transitions

- Return the result to [S03.1](../plan.md#S03.1:%20Folder%20notes) or the calling project. Collect the user’s own verdict through [S04](../plan.md#S04:%20Collect%20User%20Feedback).

---
id: upkeep
kind: plan-model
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
plan-revision: 1
derived-from:
  - ./plugin-maintenance.md
---

<a id="upkeep"></a>

# Plan: Maintain Obsidian Plugins for Double / catalog

[Maintenance goal](./plugin-maintenance.md#plugin-maintenance) · [Plugin catalog](./plugin-catalog.md#plugin-catalog)

## Conditions

Enter with a functioning Obsidian CLI and an initialized Obsidian vault at the Double project root. The intended result is a selected plugin set in that vault and a durable user assessment of how it works for Double. A CLI inventory establishes installation state. The user's trial establishes usability.

## Selection and Control Boundaries

Start each maintenance cycle at S01. The catalog is the plan's maintained Markdown deliverable. It carries plugin descriptions, selection decisions and user assessments across runs. Only explicitly selected changes apply to the project vault.

## Stages

♾️ marks stages repeated for each maintenance cycle.

| Stage | Type | Input | Output | Next |
| --- | --- | --- | --- | --- |
| [S01 Verify the Vault](#stage-s01) | ♾️ | Project checkout and running Obsidian | Confirmed CLI and vault path | S02 |
| [S02 Select Plugins](#stage-s02) | ♾️ | Catalog, inventory and user needs | Agreed changes by plugin | S03 |
| [S03 Apply Changes](#stage-s03) | ♾️ | Selected changes | Verified installation state | S04 |
| [S04 Collect User Feedback](#stage-s04) | ♾️ | Configured vault and representative tasks | User observations and ratings in the catalog | End or revisit S02 |

<a id="stage-s01"></a>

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

<a id="stage-s02"></a>

## S02: Select Plugins

Review the catalog against actual project tasks and the current inventory.

### Input Conditions

#### S02-I01: Current inventory

- S01 identifies the target vault. The catalog and any previous user assessments are available.

### Actions

- Review candidates with the user. Maintain each plugin’s description, source, selection and task. Agree which named plugins to keep, install, update, disable or remove. Record selections and retain deferred candidates.

### Output Conditions

#### S02-O01: Explicit selection

- Each requested change identifies a plugin and the desired outcome. An unlisted plugin or optional candidate alone implies no change.

### Transitions

- Continue to S03 with the agreed selection.

<a id="stage-s03"></a>

## S03: Apply Changes

Bring the named plugins to the selected state and verify the result.

### Input Conditions

#### S03-I01: Selected operations

- The target vault and the explicit operation for each affected plugin are known.

### Actions

- Inspect current state first. Use supported CLI commands to install, enable, disable or uninstall as appropriate. For an update, check the installed CLI’s capabilities and use Obsidian’s community plugin updater when needed. Built-in plugins can be enabled or disabled and are versioned with Obsidian.
- Re-read inventory after each change. On a partial failure, identify the affected plugin and recheck its state before retrying.

### Output Conditions

#### S03-O01: Verified state

- The inventory confirms the intended presence, enabled state and available version information for each selected plugin. Unresolved discrepancies are identified.

### Transitions

- Resolve discrepancies before treating an operation as successful. Continue to S04 to validate the resulting user experience.

<a id="stage-s04"></a>

## S04: Collect User Feedback

Have the user perform the corresponding Double task and assess the outcome.

### Input Conditions

#### S04-I01: Testable change

- The plugin state and representative user task are known. For removal, identify the workflow expected to remain usable.

### Actions

- Ask the user to perform the task and report what worked, what failed, and their assessment. Append the date, tested versions, relevant settings, result, user feedback and rating to the plugin catalog.

### Output Conditions

#### S04-O01: User assessment

- Each reviewed change has a user-supplied assessment tied to the tested configuration. Pending feedback stays visibly pending.

### Transitions

- End the cycle after feedback is recorded. If the user requests a change based on that feedback, return to S02.

---
id: greenhouse
kind: plan-model
status: release-candidate
template-id: plan-model-template
project-id: double
produced-by: machine-of-goals/plan-synthesis-agent
double-repository: https://github.com/densclub-rs/double
project-repository: https://github.com/densclub-rs/double
interaction-language: ru
artifact-language: en
goal-id: double-obsidian
branch: staging
plan-revision: 5
derived-from:
  - ./double-obsidian.md
  - ./path-options.md#staging
---

<a id="greenhouse"></a>

# Plan: Double in Obsidian / staging

## Conditions

### Initial State

Obsidian must be installed on the contributor’s computer. Obsidian CLI is recommended and optional for this plan.

Contributors have a checkout of the [Double project](./double-obsidian.md#double-obsidian).

### Target State

The project opens as an Obsidian vault. Its owner can pursue plugin maintenance, local documentation review, or hosted publication according to the task at hand.

### Success Criteria

S01 establishes a usable vault. Each selected subgoal returns the outcome defined in its own artifact. Completion is assessed against the owner’s selection for this run.

## Selection and Control Boundaries

After S01 the owner chooses which S02 substages to run and in which order. The owner may select any subset or stop after opening the vault. Each subgoal has its own entry conditions, plan review and realization boundaries. Completing one substage returns control to the owner.

## Stages

🔹 Occasional setup. ♾️ Recurring work. 📦 Subdivided stage. ↳ 🧩 Selectable substage.

| Stage | Type | Input | Output | Next |
| --- | --- | --- | --- | --- |
| [S01 Open the Vault](#stage-s01) | 🔹 | Checkout and installed Obsidian | Working project vault | Owner selects S02 work or stops |
| 📦 [S02 Realize Selected Subgoals](#stage-s02) | ♾️ | Working vault and owner’s selection | Verified outcomes for selected work | End or revisit selection |
| ↳ 🧩 [S02.1 Maintain Plugins](#stage-s02-1) | ♾️ | Selected plugins subgoal and working CLI | Plugin state and user assessment | Return to S02 |
| ↳ 🧩 [S02.2 Publish Locally](#stage-s02-2) | ♾️ | Selected local target and working tree | Verified local garden | Return to S02 |
| ↳ 🧩 [S02.3 Publish on GitHub Pages](#stage-s02-3) | ♾️ | Selected hosted target and main revision | Verified public garden | Return to S02 |

<a id="stage-s01"></a>

## S01: Open the Vault

Make the original repository documents usable in Obsidian.

### Input Conditions

#### S01-I01: Project checkout

- Identify the Double project root.

#### S01-I02: Obsidian available

- Confirm that Obsidian opens. The CLI is optional for this stage.

### Actions

- Open the project root as a vault and follow an existing link between project documents.

### Output Conditions

#### S01-O01: Usable vault

- Confirm that the vault resolves to the project root and that an original document and its linked destination open there.

### Transitions

- Invite the owner to select S02 substages or stop here.

<a id="stage-s02"></a>

## S02: Realize Selected Subgoals

Carry out the subgoals chosen by the owner.

### Input Conditions

#### S02-I01: Owner selection

- S01-O01 holds and the owner identifies at least one subgoal to pursue.

### Actions

- Enter the chosen substage when its own prerequisites hold. If a prerequisite is missing, report it for that subgoal and return the choice to the owner.

### Output Conditions

#### S02-O01: Selected outcomes

- Verify the output of each selected substage against its subgoal. Identify any selected outcome still pending. Other substages remain available for a future choice.

### Transitions

- End when the selected outcomes have been verified. The owner may also pause or revise the selection.

<a id="stage-s02-1"></a>

### S02.1: Maintain Plugins

Maintain the Obsidian plugins used for Double tasks.

#### Input Conditions

##### S02.1-I01: Selected subgoal and prerequisites

- The owner selected this subgoal. Initialized vault and functioning Obsidian CLI.

#### Actions

- Follow the [plugin maintenance plan](./plugin-maintenance/plan.md#upkeep) for the [selected subgoal](./plugin-maintenance/plugin-maintenance.md#plugin-maintenance).

#### Output Conditions

##### S02.1-O01: Subgoal result

- Confirm the requested plugin state and the user’s assessment in the plugin catalog.

#### Transitions

- Return to [S02](#stage-s02) for verification and the owner’s next choice.

<a id="stage-s02-2"></a>

### S02.2: Publish Locally

Review documentation changes from the working tree.

#### Input Conditions

##### S02.2-I01: Selected subgoal and prerequisites

- The owner selected this subgoal. Working-tree sources and the agreed publication rules.

#### Actions

- Follow the [local publication subgoal](./local-publication/local-publication.md#local-publication) using the [shared publication path](./path-options.md#staging).

#### Output Conditions

##### S02.2-O01: Subgoal result

- Verify the local URL, working-tree edit, page inventory, links, media and graph in the browser.

#### Transitions

- Return to [S02](#stage-s02) for verification and the owner’s next choice.

<a id="stage-s02-3"></a>

### S02.3: Publish on GitHub Pages

Publish and verify the documentation from main.

#### Input Conditions

##### S02.3-I01: Selected subgoal and prerequisites

- The owner selected this subgoal. Identified main revision and access to deploy to the project’s GitHub Pages site.

#### Actions

- Follow the [GitHub Pages subgoal](./github-pages/github-pages.md#github-pages) using the [shared publication path](./path-options.md#staging) for that revision.

#### Output Conditions

##### S02.3-O01: Subgoal result

- Verify the deployed commit, public URL and navigation against the inventory for that commit.

#### Transitions

- Return to [S02](#stage-s02) for verification and the owner’s next choice.

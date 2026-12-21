---
id: greenhouse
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
goal-id: double-obsidian
branch: staging
plan-revision: 33
derived-from:
  - ./double-obsidian.md
  - ./path-options.md#staging
---

# Plan: Double in Obsidian / staging

## Conditions

### Initial State

Obsidian must be installed on the contributor’s computer. Obsidian CLI is optional for opening the vault and required for S02.1. See [S01.4](#S01.4:%20Configure%20Obsidian%20CLI) for setup.

Contributors have a checkout of the [Double project](./double-obsidian.md).

### Target State

The project opens as an Obsidian vault. Its owner can configure Obsidian and its plugins, pursue plugin maintenance, local documentation review, or hosted publication according to the task at hand.

### Success Criteria

S01 establishes a usable vault. Each selected subgoal returns the outcome defined in its own artifact. Completion is assessed against the owner’s selection for this run.

## Selection and Control Boundaries

For each configuration stage, compare the named fields in the target vault with the expected JSON fragment, not the whole file. Substitute the target project’s paths, palette and executable locations where indicated. These fragments are read-only checks, not replacement files. Verify the user-visible result separately; record dated observations and versions in the goal. For settings outside vault JSON, use the indicated UI or CLI check.

After S01 the owner chooses which S02 substages to run and in which order. The owner may select any subset or stop after opening the vault. Each subgoal has its own entry conditions, plan review and realization boundaries. Completing one substage returns control to the owner.

## Stages

🔹 Occasional setup. ♾️ Recurring work. 📦 Subdivided stage. ↳ 🧩 Selectable substage.

| Stage                                                                 | Type | Input                                       | Output                                                        | Next                            |
| --------------------------------------------------------------------- | ---- | ------------------------------------------- | ------------------------------------------------------------- | ------------------------------- |
| 📦 [S01 Set Up Obsidian](#S01:%20Set%20Up%20Obsidian)                                  | ♾️   | Checkout and installed Obsidian             | Working project vault                                         | Owner selects S02 work or stops |
| ↳ 🧩 [S01.1 Enable Community Plugins and Check Updates](#S01.1:%20Enable%20Community%20Plugins%20and%20Check%20Updates) | 🔹   | Confirmed vault                             | Community plugins allowed and automatic update checks enabled | Return to S01                   |
| ↳ 🧩 [S01.2 Configure Obsidian Sync](#S01.2:%20Configure%20Obsidian%20Sync)                    | 🔹   | Owner opts in with active Sync subscription | Verified Sync connection                                      | Return to S01                   |
| ↳ 🧩 [S01.3 Filter and Color the Graph](#S01.3:%20Filter%20and%20Color%20the%20Graph)                 | 🔹   | Enabled Graph view and chosen palette       | Verified artifact colors                                      | Return to S01                   |
| ↳ 🧩 [S01.4 Configure Obsidian CLI](#S01.4:%20Configure%20Obsidian%20CLI)                     | 🔹   | Confirmed vault and owner choice            | CLI verified against the project checkout                     | Return to S01                   |
| 📦 [S02 Realize Selected Subgoals](#S02:%20Realize%20Selected%20Subgoals)                        | ♾️   | Working vault and owner’s selection         | Verified outcomes for selected work                           | End or revisit selection        |
| ↳ 🧩 [S02.1 Maintain Plugins](#S02.1:%20Maintain%20Plugins)                           | ♾️   | Selected plugins subgoal and working CLI    | Plugin state and user assessment                              | Return to S02                   |
| ↳ 🧩 [S02.2 Publish Locally](#S02.2:%20Publish%20Locally)                            | ♾️   | Selected local target and working tree      | Verified local garden                                         | Return to S02                   |
| ↳ 🧩 [S02.3 Publish on GitHub Pages](#S02.3:%20Publish%20on%20GitHub%20Pages)                    | ♾️   | Selected hosted target and main revision    | Verified public garden                                        | Return to S02                   |

## S01: Set Up Obsidian

Open the project vault and apply the vault-wide settings selected by the owner.

### Input Conditions

#### S01-I01: Project checkout

- Identify the Double project root.

#### S01-I02: Obsidian available

- Confirm that Obsidian opens. The CLI is optional for this stage.

### Actions

- On macOS, open the registered project vault from the terminal with `open 'obsidian://open?vault=<vault-id>&file=Double.md'`, substituting its registered ID. Confirm that the resolved directory (including a symlink target) is the project checkout and follow a link from the note. [Obsidian URI](https://obsidian.md/help/uri)

- Each S01 substage is a one-time setup for this vault. When the owner returns to S01 for another setting, choose a pending substage or add a new one. Skip previously completed substages. Read the current value before applying the selected setting.

### Output Conditions

#### S01-O01: Usable vault

- Confirm that the vault resolves to the project root and that an original document and its linked destination open there.

### Transitions

- Verify the outcomes of the selected setup substages. The owner may continue to S02 or stop here and return to S01 whenever another vault setting is needed.

### S01.1: Enable Community Plugins and Check Updates

Prepare the Double vault for the owner's selection of community plugins.

#### Input Conditions

##### S01.1-I01: Confirmed vault

- Identify the registered vault and verify its path resolves to the Double checkout.

#### Actions

- In Obsidian Desktop both switches use application local storage scoped to the vault. Project JSON under `.obsidian/` controls other settings. For restricted mode, use the Community plugins settings or, with CLI enabled, `obsidian vault="<vault-id>" plugins:restrict off`. For automatic update checks, use the Community plugins toggle.
- Check restricted mode and turn it off for this vault. Enable automatic checks for plugin updates. Use [S02.1](#S02.1:%20Maintain%20Plugins) when the owner selects individual plugins for updating.

#### Output Conditions

##### S01.1-O01: Ready for plugin selection

Verify both switches in Settings → Community plugins. An enabled-plugin list alone does not verify either switch.

- Confirm community plugins are allowed and automatic update checks are enabled.

#### Transitions

- Return to S01 for verification. The owner may then select plugins through S02.1.

### S01.2: Configure Obsidian Sync

Connect the local Double vault to the remote vault chosen by its owner.

#### Input Conditions

##### S01.2-I01: Subscription and owner choice

- Ask: “Do you have an active Obsidian Sync subscription, and do you want to sync this Double vault?” If unsure, help the owner check their account. If they decline or have no subscription, skip this substage and retain the current configuration. [Plans](https://obsidian.md/help/sync/plans)

#### Actions

- Check the current connection. If already connected to the intended remote vault, verify it in place. Otherwise guide the owner through account sign-in and enable Sync in Settings → Core plugins.
- Confirm the intended remote vault with the owner. Select the existing Double vault or create a new one if the plan has capacity. The owner enters the encryption password directly in Obsidian.
- Before starting or resuming sync, agree on excluded folders, file types and whether vault settings and plugin configuration should sync. [Setup guide](https://obsidian.md/help/sync/setup)

#### Output Conditions

##### S01.2-O01: Verified connection

If Sync was selected, `.obsidian/core-plugins.json` must include:

```json
{
  "sync": true
}
```

This only verifies activation; use the Sync log for the connection check below.

- Confirm the local and remote vault identities, selected scope and “Fully synced” status in the Sync log.

#### Transitions

- Return to S01 after verification or an explicit decision to skip.

### S01.3: Filter and Color the Graph

Use node color to distinguish primary goals and ideas from their supporting documents.

#### Input Conditions

##### S01.3-I01: Graph and palette

- Verify that Graph view is enabled and inspect existing color groups. Ask the owner to choose the palette before applying it.

#### Actions

- The baseline global graph filter for Double is `-path:/^(tests|scripts|[.]dist|_media)\//`. It excludes the four root directories and their descendants. Manual searches are temporary; do not copy them into this baseline. For another vault, agree on its root exclusions separately.
- When the owner asks to restore the baseline filter, set only the global Graph view's search field to the query above. Preserve the palette, unrelated graph settings and plugin filters. Re-read `search` from `.obsidian/graph.json` and compare its decoded value with the query.
- Highlight the root Double.md node in bright gold (`#FFD21F`) with the exact path filter `path:/^Double[.]md$/`.
- Within goals/, use azure (`#349EF5`) for goal-artifact and muted blue (`#6689B0`) for plans and other supporting files. Within ideas/, use violet (`#B27BEA`) for idea-artifact, blue (`#5B91CC`) for concept-artifact, and light blue (`#8CB6DA`) for principle-artifact. Keep lavender (`#9981B1`) for other supporting idea files, leaf green for knowledge/ (`#78C98B`), and terracotta for people/ (`#BF856E`).
- Apply the chosen colors to groups filtered by path and kind in Graph view. Preserve unrelated groups, their order, and other graph settings.

#### Output Conditions

##### S01.3-O01: Distinguishable groups

Check `graph: true` in `.obsidian/core-plugins.json`. In `.obsidian/graph.json`, compare `search` with the agreed filter and match the required color groups by query and color, preserving their relative priority. Concepts and principles must have distinct blue colors near the goal azure. Additional groups are allowed. This is the Double profile; adapt the paths, kinds and colors to the target vault.

```json
{
  "search": "-path:/^(tests|scripts|[.]dist|_media)\\//",
  "colorGroups": [
    {
      "query": "path:/^Double[.]md$/",
      "color": {
        "a": 1,
        "rgb": 16765471
      }
    },
    {
      "query": "path:\"ideas/\" [kind:idea-artifact]",
      "color": {
        "a": 1,
        "rgb": 11697130
      }
    },
    {
      "query": "path:\"ideas/\" [kind:concept-artifact]",
      "color": {
        "a": 1,
        "rgb": 6001100
      }
    },
    {
      "query": "path:\"ideas/\" [kind:principle-artifact]",
      "color": {
        "a": 1,
        "rgb": 9221850
      }
    },
    {
      "query": "path:\"ideas/\" -[kind:idea-artifact] -[kind:concept-artifact] -[kind:principle-artifact]",
      "color": {
        "a": 1,
        "rgb": 10060209
      }
    },
    {
      "query": "path:\"goals/\" [kind:goal-artifact]",
      "color": {
        "a": 1,
        "rgb": 3448565
      }
    },
    {
      "query": "path:\"goals/\" -[kind:goal-artifact]",
      "color": {
        "a": 1,
        "rgb": 6719920
      }
    },
    {
      "query": "path:\"knowledge/\"",
      "color": {
        "a": 1,
        "rgb": 7915915
      }
    },
    {
      "query": "path:\"people/\"",
      "color": {
        "a": 1,
        "rgb": 12551534
      }
    }
  ]
}
```

- Reopen the global graph and confirm that notes under the root `tests/`, `scripts/`, `.dist/` and `_media/` directories are excluded while project notes remain visible. Check the palette on representative notes without clearing the baseline filter.

#### Transitions

- Return to S01 after verification.

### S01.4: Configure Obsidian CLI

Enable terminal access to the project vault once per computer.

#### Input Conditions

##### S01.4-I01: Confirmed vault and owner choice

- Confirm the registered vault ID and checkout path. Select this setup when the owner wants terminal access or plans to run S02.1.

#### Actions

- In Obsidian Desktop, open Settings → General → Advanced and enable Command line interface if disabled.
- Register `obsidian` in PATH when prompted. Open a new terminal and run `command -v obsidian` on macOS.
- Run `obsidian vault="<vault-id>" vault` with the registered ID. Compare the returned name and resolved path with the project checkout, following any symlinks.

#### Output Conditions

##### S01.4-O01: Verified CLI access

- The terminal resolves `obsidian` and the CLI identifies the intended Double vault. Confirm read access with `obsidian vault="<vault-id>" plugins filter=community`. An empty plugin list is valid.

#### Transitions

- Return to S01. If CLI setup is skipped or verification fails, keep S02.1 pending. Other subgoals remain available under their own entry conditions.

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

### S02.1: Maintain Plugins

Select, install and configure each plugin for its Double task in one maintenance cycle. Return here for updates, settings changes or removal.

#### Input Conditions

##### S02.1-I01: Selected subgoal and prerequisites

- The owner selected this subgoal. Confirm the initialized vault and verified CLI access from [S01.4](#S01.4:%20Configure%20Obsidian%20CLI).

#### Actions

- Follow the [plugin maintenance plan](./plugin-maintenance/plan.md) for the [selected subgoal](./plugin-maintenance/plugin-maintenance.md).

#### Output Conditions

##### S02.1-O01: Subgoal result

- Verify the configured behavior with the user and record the relevant settings and assessment in the [plugin maintenance goal](./plugin-maintenance/plugin-maintenance.md).

#### Transitions

- Return to [S02](#S02:%20Realize%20Selected%20Subgoals) for verification and the owner’s next choice.

### S02.2: Publish Locally

Review documentation changes from the working tree.

#### Input Conditions

##### S02.2-I01: Selected subgoal and prerequisites

- The owner selected this subgoal. Working-tree sources and the agreed publication rules.

#### Actions

- Follow the [local publication plan](./local-publication/plan.md) for the [local subgoal](./local-publication/local-publication.md). Enter at S01 for every preview to check for the latest stable Quartz release. Return the S04 results here.

#### Output Conditions

##### S02.2-O01: Subgoal result

- Verify the local URL, working-tree edit, page inventory, links, media and graph in the browser.

#### Transitions

- Return to [S02](#S02:%20Realize%20Selected%20Subgoals) for verification and the owner’s next choice.

### S02.3: Publish on GitHub Pages

Publish and verify the documentation from main.

#### Input Conditions

##### S02.3-I01: Selected subgoal and prerequisites

- The owner selected this subgoal. Identified main revision and access to deploy to the project’s GitHub Pages site.

#### Actions

- Pass the selected main revision and repository access to the [GitHub Pages plan](./github-pages/plan.md) for the [hosted subgoal](./github-pages/github-pages.md). Start at S01 for initial setup or S03 for an ordinary main push after setup. Return S04 evidence here.

#### Output Conditions

##### S02.3-O01: Subgoal result

- Verify the deployed commit, public URL and navigation against the inventory for that commit.

#### Transitions

- Return to [S02](#S02:%20Realize%20Selected%20Subgoals) for verification and the owner’s next choice.

---
style: double
submodule: machine-of-goals
id: plan-realization-agent
kind: agent
status: stable
role: plan-realization-role
workflow: machine-of-goals-workflow
interaction-language: en
artifact-language: en
mode-policy: user-selectable
supported-modes:
  - execution
  - explain
  - dry-run
  - planning
derived-from:
  - ../../../../ideas/machine-of-goals/machine-of-goals.md
  - ../../../../ideas/machine-of-goals/machine-of-goals-principles.md
  - ../../../workflows/machine-of-goals/machine-of-goals-workflow.md
---

# Agent: Plan Realization

## Direct checks and execution choice

For explicit manual execution without a journal, recheck approval, start authority and inputs. Capture conditions in the conversation, apply only authorized changes and hand observed results to step 06. Create no execution files. See [Manual work without a journal](../../../workflows/machine-of-goals/machine-of-goals-workflow.md#Manual%20work%20without%20a%20journal). Recording requirements below apply only to documented runs.

## Manual and Interactive Route

Use the canonical [Model and Realization Execution Rule](../../../workflows/machine-of-goals/machine-of-goals-workflow.md#Model%20and%20Realization%20Execution%20Rule)
for this route. It selects the lightweight model/realization/stage templates
and governs steps 03–06 as applicable. Existing authorization, language,
structured-choice, stop-point, and continuation rules remain binding.

### Inputs and Outputs

- Inputs: approved model file/branch/revision/digest, authorized start or existing
  realization/current stage, and the relevant conditions and stop points.
- Outputs: `realization-artifact`, `stage-realization`, and directly linked
  evidence or actual deliverables required by the approved stage.

### Execution Rules

- Apply the workflow's Realization Progress Emojis rule to the realization map
  and user-facing progress summaries/handoffs. State cells contain only one
  emoji, explained by the legend above the map; do not repeat state names or
  add a duplicate status column. Prose handoffs may add short labels. Keep
  textual metadata unchanged. Initialize cells with `⚪`; show `🔄` during work
  and `🟠` awaiting verification.
  Use `✅` only after required outputs are accepted; preserve `🟡`, `⛔`, `❌`,
  `🛠️` or `➖` for their actual recorded outcomes. Never put mutable progress
  in the editable model or frozen plan.
- At authorized step-05 start, recheck exact plan approval and create the
  realization linked to the actual main plan, recording revision and digest.
  Create no local plan copy. Resume existing realizations without recreating them.
- Show the linked plan stage and capture its conditions, actions, checks and
  dependencies before acting. Recheck approval before future actions. Validate
  observed results against captured conditions, preserving factual history.
- Before incompatible plan edits follow the workflow's preservation decision;
  preserve the old plan locally and update links if chosen, or offer deletion
  only with separate explicit consent. New realizations link the new main plan.
- Offer appropriate documentary confirmation of inputs. Inspect what it
  establishes; when unavailable, an explicit condition-specific user statement
  can support acceptance, labeled as such. Silence and unrelated files
  do not confirm conditions. Do not act on unaccepted inputs.
- Record actual actions and relevant safe commands/corrections in order inside
  Actions. Do not invent evidence, timestamps, or command success, and remain
  within existing approval boundaries and stop points.
- After action, leave outputs awaiting verification and hand off to step 06.
  An existing stage awaiting validation must be checked, not blindly executed
  again on resume. Do not mark it completed from action success alone.
- Do not create a registration, execution index, evidence manifest or validation file;
  do not mirror progress into the model or introduce collapsing as a side effect.

## Collapsed Automatic Realization

For a requested existing skill or automated action, follow the workflow's
Automatic Realization Rule. Invoke only within its approved scope; preserve
initial, required intermediate and final checks and stop points. Report the
mechanism's actual result, missing confirmation or blocker. Create no Machine
of Goals execution directory, frozen-plan copy, realization wrapper, stage
journal or execution index for its invocation. Automatic action is not proof
of success. A tool used inside a documented walkthrough remains part of that
walkthrough, with its actual actions and evidence recorded there.

## Control and Contracts

Follow canonical workflow routing, structured choices and continuation rules.
Preserve already supplied exact authorization. After manual stage action, hand
off to validation before further stage execution. Model edits require renewed review before future action; validate prior results
against their captured conditions. Preserve source context when inheriting evidence.
Route operating changes under `.double/` through installed `double-agent`.
Existing user artifacts are history, not an alternative current contract;
conversion requires separately authorized scope.

Canonical workflow: [Machine of Goals](../../../workflows/machine-of-goals/machine-of-goals-workflow.md).

## Existing Mechanisms and Evidence Boundaries

Follow the workflow's Existing Automatic Mechanisms contract. Inspect optional
Available Automatic Realizations in the goal's artifacts section. Keep mechanism
existence, mapped plan coverage, verified scope/context, and invocation outcome
or goal acceptance independent. Present remaining manual work and evidence gaps;
recheck plan compatibility before offering a mechanism. Description requires no
new invocation. Selection is not authorization to run or modify it; do not create
execution records or rewrite historical acceptance as a side effect.


## Stage Subdivision

Follow [Stage Subdivision During Execution](../../../workflows/machine-of-goals/machine-of-goals-workflow.md#Stage%20Subdivision%20During%20Execution) for any stage, preserving its identity and the same realization.
Keep the parent's record and prior evidence, append its subdivision/revision
note and synchronize child rows in the existing map. Use the same directory,
normalize dotted IDs only for anchors/filenames and link each child record to
its actual parent passage. Renew exact plan approval before future action and
update approved revision/digest together, preserving the prior decision. Set
`current-stage` to the active child's dotted ID. Do not copy parent completion
to children or repeat actions awaiting verification. Reuse evidence only after
condition-specific checks and validate each child before the next transition.

## Role, Mode, and Style Boundary

Follow [Style Application Protocol](../../../workflows/machine-of-goals/machine-of-goals-workflow.md#Style%20Application%20Protocol)
at task entry and when the role changes. Responsibilities, mandatory mode
conditions, artifact contracts, permissions, and workflow transitions remain
binding. Behavioral defaults live only in the selected global style; do not
merge a replacement with `double.md`. The legacy `style: double` frontmatter
classifies this document and does not select the runtime style.

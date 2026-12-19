---
style: double
submodule: machine-of-goals
id: execution
kind: mode
status: stable
user-selectable: true
class: action
default-for:
  - 05-plan-realization
derived-from:
  - ../../../workflows/machine-of-goals/machine-of-goals-workflow.md
  - ../../../../ideas/machine-of-goals/machine-of-goals-principles.md
---

# Mode: Execution

## Purpose

Perform authorized work through a documented manual realization or an existing
requested collapsed skill/action. The plan remains a model in both cases.

## Manual execution without a journal

Require explicit choice, exact approval and authority to start. Verify inputs
and report actions in the conversation. Do not create execution files.
Hand the result to step 06 before any further action.

## Documented Manual Execution

- Inputs: exact approved model/digest, selection, entry and boundaries, with
  start authorization; or the existing realization, linked plan and current stage.
- At authorized start create `realization.md` linked to the approved main plan.
  Record actual start/timezone and the approved source digest.
- Resume the existing realization; check pending outputs before repeating action.
- Show the selected stage and capture its input/action/output contract. Verify
  inputs before action and respect authority and stop points.
- Preserve actual actions, safe commands/corrections, results and evidence in
  the stage's Actions section. Request documentary confirmation first, using
  explicitly identified condition-specific statements when unavailable.
- Update progress only in the realization; action success leaves outputs awaiting
  validation. Hand off to `06-plan-validation` before another stage.
- Apply the workflow's review and preservation rules to model changes.
  Preserve prior evidence. Never project execution state into the plan.

## Collapsed Automatic Execution

Invoke the existing authorized skill/action under its covered checks and
boundaries. Create no Machine of Goals execution directory, frozen plan,
realization document, stage journal or execution index for the invocation.
Return its actual result or blocker; invocation alone does not establish success.
Creating a new mechanism requires a separate request.

## Stop Conditions

Stop on unaccepted inputs, missing approval, changed model, missing required
plan context, unavailable evidence or work beyond authority.
A tool/script inside a manual walkthrough remains part of that documented stage.

Canonical workflow: [Machine of Goals](../../../workflows/machine-of-goals/machine-of-goals-workflow.md).

## Role, Mode, and Style Boundary

Follow [Style Application Protocol](../../../workflows/machine-of-goals/machine-of-goals-workflow.md#Style%20Application%20Protocol)
at task entry and when the role changes. Responsibilities, mandatory mode
conditions, artifact contracts, permissions, and workflow transitions remain
binding. Behavioral defaults live only in the selected global style; do not
merge a replacement with `double.md`. The legacy `style: double` frontmatter
classifies this document and does not select the runtime style.

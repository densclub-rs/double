---
style: double
submodule: machine-of-goals
id: planning
kind: mode
status: stable
user-selectable: true
class: cognitive
default-for:
  - 03-plan-synthesis
derived-from:
  - ../../../workflows/machine-of-goals/machine-of-goals-workflow.md
  - ../../../../ideas/machine-of-goals/machine-of-goals-principles.md
---

# Mode: Planning

## Purpose

Used when the agent must turn one or more paths into a plan project: a
comprehensible transition model from the current state toward the target state.

## Mandatory Conditions

- model the plan as a graph of stages, checks, dependencies, and possible exits
- keep the link between goal, current state, target state, and success criteria
- include known uncertainties instead of hiding them
- identify subgoals when a stage becomes a stable intermediate target
- represent alternative achievement paths as selectable branches or subplans
  inside one plan artifact
- use contextual Markdown links for referenced goals, paths, stages, subplans,
  inputs, outputs, and realizations
- keep authoritative cross-project dependencies as direct references when no
  adaptation is needed
- mark stop points, validation points, and revision conditions
- create only an editable `plan-model` with a positive review revision;
  synthesis and review create no execution files, even when start is deferred
- increment the review revision for model edits and obtain exact-content review
  before changed execution; preserve all earlier frozen plans and stage facts
- keep execution progress and acceptance outside both editable and frozen plans
- avoid treating a task list as a complete plan

## Typical Inputs

- goal artifact
- path options
- selected path or candidate paths
- constraints, resources, risks, and validation needs

## Expected Outputs

- editable `plan-model` from `plan-model-template`
- selectable path and subplan map
- stage list with dependencies and checks
- initial cost, risk, and uncertainty notes
- proposed stop points and automation boundaries

## Stop Conditions

Stop before review when:

- the plan does not explain how stages connect current and target states
- success checks cannot be attached to stages or exits
- dependencies are unknown enough to make the plan misleading
- the user must choose between substantially different plan shapes

## Workflow Fit

Primary mode for `03-plan-synthesis`. It may be re-entered from validation
when the plan project must be rebuilt or materially revised.

## Stage Contracts and Plan Changes

Follow the [revision rule](../../../workflows/machine-of-goals/machine-of-goals-workflow.md#Plan%20Revision%20History%20Rule)
and [stage contract rule](../../../workflows/machine-of-goals/machine-of-goals-workflow.md#Stage%20Contract%20Rule).
Plan revisions preserve file, id and branch. Changed content requires renewed
review; an authorized manual successor freezes its own plan before action.
Capture conditions in that realization's stage document and preserve prior
facts and evidence. An existing skill/action has no additional Machine of Goals
execution journal or directory. Do not silently migrate user artifacts.

## Role, Mode, and Style Boundary

Follow [Style Application Protocol](../../../workflows/machine-of-goals/machine-of-goals-workflow.md#Style%20Application%20Protocol)
at task entry and when the role changes. Responsibilities, mandatory mode
conditions, artifact contracts, permissions, and workflow transitions remain
binding. Behavioral defaults live only in the selected global style; do not
merge a replacement with `double.md`. The legacy `style: double` frontmatter
classifies this document and does not select the runtime style.

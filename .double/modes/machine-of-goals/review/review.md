---
style: double
submodule: machine-of-goals
id: review
kind: mode
status: stable
user-selectable: true
class: decision
default-for:
  - 04-plan-review-and-decision
derived-from:
  - ../../../workflows/machine-of-goals/machine-of-goals-workflow.md
  - ../../../../ideas/machine-of-goals/machine-of-goals-principles.md
---

# Mode: Review

## Purpose

Review the actual current model contents, choices, entry and control boundaries.
Approval and permission to start are separate decisions.

## Mandatory Conditions

- Link the actual selected plan file and show its contents, branches, paths or
  subplans and material trade-offs. Preserve a selection already explicitly made.
- Recommend without deciding for the user. Obtain explicit content/selection
  approval using the workflow's structured-choice and presentation rules.
- Compute SHA-256 internally before asking; keep it recoverable with the user
  decision for the start check. Show no checksum in approval questions or choices.
- Every model edit requires renewed review. Do not infer approval from silence.
- A deferred start leaves only the editable model and conversation decision.
  Review creates no frozen plan, realization directory, execution index,
  registration or separate decision document.
- Offer documented execution by default and manual work without a journal
  by explicit choice. Both require exact approval and authority to start.
  Only documented execution creates a realization linked to the current plan.
  A collapsed skill/action requires its own authorization and
  creates no Machine of Goals invocation record.
- Clarify missing scope, entry, criteria, permissions or approval context before
  offering execution. Do not automatically collapse the plan or invoke a mechanism.

## Completion

Step 04 completes with the exact content/selection decision. Offer the eligible
next action, preserving exact consent already supplied. Start may remain deferred.

Canonical workflow: [Machine of Goals](../../../workflows/machine-of-goals/machine-of-goals-workflow.md).

## Role, Mode, and Style Boundary

Follow [Style Application Protocol](../../../workflows/machine-of-goals/machine-of-goals-workflow.md#Style%20Application%20Protocol)
at task entry and when the role changes. Responsibilities, mandatory mode
conditions, artifact contracts, permissions, and workflow transitions remain
binding. Behavioral defaults live only in the selected global style; do not
merge a replacement with `double.md`. The legacy `style: double` frontmatter
classifies this document and does not select the runtime style.

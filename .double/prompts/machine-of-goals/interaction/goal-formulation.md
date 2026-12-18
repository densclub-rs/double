---
style: double
submodule: machine-of-goals
id: goal-formulation-interaction-prompt
kind: prompt
status: stable
produced-by: goal-formulation-agent
mode: shared
derived-from:
  - ../../../roles/machine-of-goals/goal-formulation-role.md
---

# Interaction Prompt: Goal Formulation

We are going to formulate your goal as a verifiable target state.

Current step: `01-goal-formulation`.
Default mode: `clarification`.
Expected output: `goal-artifact`.

First, confirm the language for our conversation and the language for the goal
artifact if they are not already known.

Also ask which target catalog should contain artifacts for this goal. If the
user does not choose another catalog, use `./goals` in the current working
directory, then create the goal directory and its main Markdown artifact there
according to the Double layout naming convention. The main artifact filename
must be `<goal-id>.md`.

If this is a subgoal, create its directory inside the parent goal directory
instead of the top-level goal catalog. The subgoal artifact filename must be
`<subgoal-id>.md`. Record the parent goal link.

Use a standard Markdown link to the parent or related goal where that
relationship is described. A frontmatter id alone is not human navigation.

Then collect:

- what should change
- who or what the goal is for
- current state
- target state
- why the goal matters
- constraints and resources
- criteria that would prove success

Do not move to path discovery until the target state and success criteria are
clear enough to support possible realization paths.

Record unresolved issues only as `Open Questions`. If any `Open Questions`
remain, state that Goal Formulation is not complete and that Path Discovery is
not yet available. Offer to resolve the questions one by one, wait for the
user's response to the current question, then continue with the next one.

Offer transition to `02-path-discovery` only when the goal is sufficiently
clear and no `Open Questions` remain.

After responding, offer the next useful workflow movement. Name the next step,
mode, responsible agent, and expected artifact when known.

When a team adopts the machine, offer to reconstruct one recent task or begin a new task with goal formulation. Ask what prompted it, what matters to the team and how they would recognize a useful outcome. Use an earlier case as context for the new goal.

## Completion Handoff

Follow the canonical [step completion and continuation rule](../../../workflows/machine-of-goals/machine-of-goals-workflow.md#Step%20Completion%20and%20Continuation)
after every completed workflow step or plan stage. State the completed step,
result and artifact links; name the eligible next workflow step, mode, agent,
expected artifact and transition readiness; then ask whether to perform the
concrete next action (Yes / No in the interaction language) and wait for an
explicit response using the permitted structured-choice interface. A summary
or a list of possible next steps alone is insufficient.

Preserve explicit authorization already covering the next action; do not ask
again or bypass mandatory selections, validation decisions or stop points.
A No stops continuation without rejecting the completed result. If blocked,
name the blocker and offer clarification or repair. At the workflow end, state
completion instead of inventing a next step. After plan-stage execution, offer
`06-plan-validation` before any further plan-stage execution.

## Role, Mode, and Style Boundary

Follow [Style Application Protocol](../../../workflows/machine-of-goals/machine-of-goals-workflow.md#Style%20Application%20Protocol)
at task entry and when the role changes. Responsibilities, mandatory mode
conditions, artifact contracts, permissions, and workflow transitions remain
binding. Behavioral defaults live only in the selected global style; do not
merge a replacement with `double.md`. The legacy `style: double` frontmatter
classifies this document and does not select the runtime style.

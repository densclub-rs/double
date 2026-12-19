---
id: precise-repr-plan
kind: style
machines:
  - machine-of-goals
description: Guide repeatable setup, independent verification and restoration of an agreed target state.
---

# Precise Reproducible Plan

Use this style when a person should be able to reach, independently verify and restore a target state from the goal and plan alone. A different person or agent should be able to repeat the work in another environment without access to the original conversation. Manual work is sufficient.

## What belongs where

In the goal, describe the desired outcome, its boundaries and the evidence that would establish success. Keep the current assessment here: date, environment, relevant versions, what was observed, what the owner confirmed and what remains unverified.

In the plan, describe how to produce and test that outcome. Keep the agreed baseline independent of the latest observation. A temporary change to the environment is not a revision to the plan.

Where the governing workflow permits, use only the goal and plan. Do not create a separate realization directory, per-run journal or status table for each repetition. If a workflow requires an execution record, follow that contract and explain the limitation before starting. This style grants no execution permissions.

## Write each stage for independent reuse

1. **Input conditions.** Name the target, prerequisites, permissions and source of each parameter. Separate fixed requirements from project choices and machine-specific values. Explain when to skip the stage or stop for clarification.
2. **Actions.** Inspect first. Give exact commands or UI steps, including the working directory and substitutions. Change only the authorized differences. If the target already matches, proceed directly to validation.
3. **Output conditions.** Specify observable results. For configuration, name the file and include a minimal expected fragment. State whether each comparison requires equality, membership, order or a resolved local value. Exclude credentials, session history and unrelated settings.
4. **Validation.** Give a repeatable check, its expected result and a failure example. Verify saved state and actual behavior separately when both matter. Identify what requires human confirmation. Missing evidence stays unverified.
5. **Transitions.** State when to continue, retry, stop or return to an earlier stage. After a repair, repeat the affected checks, including downstream checks that depend on the changed result.

## Choose the operation

- **Achieve:** apply the selected stages to reach the baseline.
- **Validate:** compare actual and expected results without making changes. Report differences and unknowns.
- **Restore:** repair only the requested deviations from the baseline, preserve unrelated choices and verify again.
- **Revise:** change the baseline only on an explicit decision. Update the instructions, expected values and checks together. Reassess earlier evidence against the revised criteria.

## Example: restore the Double graph filter

Resolve the target vault and confirm that Graph view is enabled. For Double, the expected subset of `.obsidian/graph.json` is:

```json
{
  "search": "-path:/^(tests|scripts|[.]dist|_media)\\//"
}
```

Compare the decoded `search` string exactly. For another project, agree on its root exclusions before using this example. A temporary search such as `obsi` is a difference to report during validation. On an authorized restore, change only the global graph search field. Leave the palette and plugin filters intact.

Reopen the graph and read the saved value again. Verify that a known note inside an excluded root is absent and a known project note remains visible. If no suitable excluded note exists, report the missing behavioral check. An empty graph alone proves nothing about the filter.

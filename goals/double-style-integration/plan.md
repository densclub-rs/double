---
id: selection
kind: plan-model
status: stable
template-id: plan-model-template
project-id: double
produced-by: machine-of-goals/plan-synthesis-agent
double-repository: https://github.com/densclub-rs/double
project-repository: https://github.com/densclub-rs/double
interaction-language: ru
artifact-language: en
goal-id: double-style-integration
branch: shared
plan-revision: 2
derived-from:
  - ./double-style-integration.md
  - ./path-options.md
---

# Plan: Consistent Style Selection Across Double / shared

[Goal](./double-style-integration.md) · [Selected path](./path-options.md#Shared%20protocol%20first)

## Conditions and boundaries

Use the current Double checkout and isolated test installations. Preserve existing edits, personal styles and historical records. Route idea changes through their owning workflow and operating changes through Double Agent. Obtain required approvals before edits. No publication, mass migration or changes to a live vault are included.

## Stages

| Stage | Type | Input | Output | Next |
| --- | --- | --- | --- | --- |
| [S01 Align the ideas](#S01%20Align%20the%20ideas) | 🔹 | Six source areas | Consistent responsibilities | S02 |
| [S02 Discover styles](#S02%20Discover%20styles) | 🔹 | Agreed scope | Installable library | S03 |
| [S03 Resolve a plan choice](#S03%20Resolve%20a%20plan%20choice) | 🔹 | Installed fixtures | Consistent routing | S04 |
| [S04 Verify without a journal](#S04%20Verify%20without%20a%20journal) | 🔹 | Selection contract | Two manual execution options | S05 |
| [S05 Exercise the integration](#S05%20Exercise%20the%20integration) | ♾️ | Candidate contracts | Verified behavior | Return to owner |

## S01 Align the ideas

**Input:** Read the [six ideas](./double-style-integration.md#8.%20Resources), their concepts and principles. Reproduce the existing style and goal test failures before changing expectations.

**Actions:** Define precedence once in Double Styles. Explain module responsibilities in Double Software Project, handoff in Double Agent, independent task boundaries in Ideas, project rules in Knowledge and plan selection and evidence in Goals. Link shared definitions. Change only affected passages.

**Output:** Trace each responsibility to its owning idea. Check that no principle allows a style to change permissions, suppress evidence or combine recommendations. Resolve contradictions with the owner before S02.

## S02 Discover styles

**Input:** Agreed scope and a disposable installation containing an official library and personal files.

**Actions:** Add optional `machines` and `description` metadata to the specialized style. Require `kind: style` and a unique `id` for new styles. Keep plain Markdown fixtures for legacy paths. Refresh the [manifest](../../styles/manifest.json) and validate package contents and checksums.

**Output:** The installed official style `precise-repr-plan` is offered for Goals only. A same-named `custom/` file with a different ID remains distinct. Duplicate IDs require resolution. A legacy file still loads by explicit selection. Repair inventory mismatches before S03.

## S03 Resolve a plan choice

**Input:** S02 fixtures, a project role rule and two independent plans.

**Actions:** Update all four shared protocols together. Add an optional `style` ID to the plan template and preserve it during review, revision, export and import. Ask the owner before saving a choice. Apply it only in the active plan context. Preserve existing rule precedence otherwise. Check the real catalog boundary on every load.

**Output:** Direct and routed entry produce the same style despite a conflicting role preference. Switching plans or leaving plan work restores the applicable rule. An unavailable choice produces a warning and the default without rewriting the plan. Reject paths outside the catalog. Verify protocol parity and round-trip the chosen ID before S04.

## S04 Verify without a journal

**Input:** Reviewed plan, explicit execution choice and test cases with and without historical records.

**Actions:** Update the Goals workflow, relevant agents, prompts, templates and skill entry together. Keep documented execution as the existing default. Offer manual execution without a journal independently of style. Preserve plan review, authorization, stage checks and approval invalidation after edits. For read-only validation, report observed, failed and unverified conditions without writing files.

**Output:** A fresh session can verify current state using the plan alone. Missing evidence leaves a condition unverified. No journal appears in the record-free case. A documented run still preserves its stage evidence and history. Stop if either route bypasses approval.

## S05 Exercise the integration

**Input:** Disposable copy of the [Obsidian graph example](../double-obsidian/plan.md#S01.3:%20Filter%20and%20Color%20the%20Graph), both styles and candidate workflows.

**Actions:** Select the specialized style for the copy. Set a temporary search, validate without writes, authorize a restore in the fixture, validate again and repeat the restore. Compare parsed JSON before and after. Test entry through Double Agent and directly through Goals. Switch to independent Ideas and Knowledge tasks and check that the plan choice no longer applies.

**Output:** Only `search` changes on the first restore; the second makes no change. Check visible and excluded sample notes. Verify that the original vault and project rules remain unchanged. Run `tests/double-styles`, `tests/machine-of-goals`, `tests/double-exchange` and the release suite. Report skipped checks and unresolved failures separately. Return mismatches to the responsible stage before declaring success.

---
id: selection
kind: plan-model
style: precise-repr-plan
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
plan-revision: 3
derived-from:
  - ./double-style-integration.md
  - ./path-options.md
---

# Plan: Consistent Style Selection Across Double / shared

[Goal](./double-style-integration.md) · [Selected path](./path-options.md#Shared%20protocol%20first)

## Conditions

### Initial State

Use the current Double checkout and isolated test installations. Preserve
existing edits, personal styles and historical records.

### Target State

Double Agent and all three machines discover and resolve a single applicable
style consistently. The selected style guides behavior without changing role,
mode, permission or evidence obligations.

### Success Criteria

Meet the applicable [goal success criteria](./double-style-integration.md#6.%20Success%20Criteria).
Claims about live sessions or rendered graph behavior require direct
observation; structural tests alone do not establish them.

## Selection and Control Boundaries

Route idea changes through their owning workflow and operating changes through
Double Agent. Obtain required approvals before edits. No publication, catalog-wide
migration or changes to a live vault are included in this goal's plan.

## Stages

| Stage | Type | Input | Output | Next |
| --- | --- | --- | --- | --- |
| [S01 Align the ideas](#S01%20Align%20the%20ideas) | 🔹 | Six source areas | Consistent responsibilities | S02 |
| [S02 Discover styles](#S02%20Discover%20styles) | 🔹 | Agreed scope | Installable library | S03 |
| [S03 Resolve a plan choice](#S03%20Resolve%20a%20plan%20choice) | 🔹 | Installed fixtures | Consistent routing | S04 |
| [S04 Verify without a journal](#S04%20Verify%20without%20a%20journal) | 🔹 | Selection contract | Two manual execution options | S05 |
| [S05 Exercise the integration](#S05%20Exercise%20the%20integration) | ♾️ | Candidate contracts | Verified behavior | Return to owner |

## S01 Align the ideas

Align style, role and mode responsibilities across the six ideas and their
consuming contracts.

### Input Conditions

#### S01-I01: Source Contracts Available

The six ideas, their concepts and principles, and the consuming operating
contracts are available in the checkout. Read their current contents.

#### S01-I02: Baseline Checks Reproduced

Run the relevant existing style and goal checks before changing expectations.
Record failures and their scope.

### Actions

Define precedence once in Double Styles. Explain module responsibilities in
Double Software Project, handoff in Double Agent, independent task boundaries
in Ideas, project rules in Knowledge, and plan selection and evidence in Goals.
Link shared definitions and change only affected passages.

### Output Conditions

#### S01-O01: Responsibilities Aligned

Trace style selection, routing, execution and verification to their owning
concepts and contracts. Check that mandatory role and mode conditions remain
separate from style recommendations.

#### S01-O02: Obligations Preserved

Verify that no style rule can authorize actions, suppress evidence or bypass
approval. Resolve contradictions with the owner before S02.

### Transitions

Continue to S02 only after responsibilities and obligations are consistent.
Return conflicts to the owner rather than weakening a mandatory contract.

## S02 Discover styles

Discover and install official styles without overwriting user-owned styles or
losing legacy selection support.

### Input Conditions

#### S02-I01: Catalog Sources Available

Use a disposable installation with an official style library and a personal
`custom/` catalog. Keep the source vault and installed user styles untouched.

#### S02-I02: Package Baseline Known

Record the official manifest, file hashes and package contents before changing
the release candidate.

### Actions

Add optional `machines` and `description` metadata to the specialized style.
Require `kind: style` and a unique `id` for new styles. Keep plain Markdown
fixtures for legacy paths. Refresh the [manifest](../../styles/manifest.json)
and validate package contents and checksums.

### Output Conditions

#### S02-O01: Official Style Discoverable

The installed official `precise-repr-plan` style is offered for Machine of Goals
only, with expected metadata and a matching package hash.

#### S02-O02: Other Catalog Cases Preserved

A personal namesake with a different ID remains distinct; duplicate IDs are
reported for resolution; a legacy plain-Markdown style remains selectable.
Verify both catalog origins independently.

### Transitions

Continue to S03 after package and catalog checks pass. Repair inventory or
preservation failures in S02.

## S03 Resolve a plan choice

Resolve one effective style consistently for an active plan, direct or routed
entry, and project/role context.

### Input Conditions

#### S03-I01: Plan and Rule Fixtures Available

Use two independent plans, an explicit plan style, a project role rule and
disposable official/personal catalog entries.

#### S03-I02: Exchange Fixtures Available

Provide valid and invalid plan-exchange archives for selection and path checks.

### Actions

Update all four shared protocols together. Add an optional `style` ID to the
plan template and preserve it during review, revision, export and import. Ask
the owner before saving a choice. Apply it only in the active plan context.
Preserve existing rule precedence and check the real catalog boundary on every
load.

### Output Conditions

#### S03-O01: Selection Is Consistent and Scoped

Direct and routed entry resolve the same style. An explicit plan selection
takes precedence while that plan is active; switching plans or leaving plan
work restores the applicable project rule. An unavailable or duplicate choice
is reported without silently rewriting the plan.

#### S03-O02: Resolution Is Safe and Portable

Reject paths outside the catalog, preserve the selected ID through archive
round trips, and retain legacy path-based Markdown selection. Verify protocol
parity and contract tests.

### Transitions

Continue to S04 only when selection, fallback and exchange checks pass. Return
protocol divergence or unsafe resolution to S03.

## S04 Verify without a journal

Verify that read-only validation and manual execution without a journal remain
separate, authorized routes beside documented execution.

### Input Conditions

#### S04-I01: Both Execution Routes Specified

Use a reviewed plan, an explicit execution-route choice and disposable cases
with and without an existing realization.

### Actions

Update the Goals workflow, relevant agents, prompts, templates and skill entry
together. Keep documented execution as the existing default. Offer manual
execution without a journal independently of style. Preserve plan review,
authorization, stage checks and approval invalidation after edits.

### Output Conditions

#### S04-O01: Read-Only Validation Preserved

A fresh session can validate from the goal and plan without writes, status
promotion or repair. Missing evidence remains unverified.

#### S04-O02: Manual Routes Preserve Their Contracts

Manual work without a journal requires independent authorization and creates
no execution record. Documented execution remains available and retains its
required historical evidence. Approval invalidation and stage verification
remain enforced for both routes.

### Transitions

Continue to S05 when both routes satisfy their respective conditions. Return
any approval or evidence bypass to S04.

## S05 Exercise the integration

Exercise selection and graph-filter restoration in a disposable copy of the
[Obsidian graph example](../double-obsidian/plan.md#S01.3:%20Filter%20and%20Color%20the%20Graph).

### Input Conditions

#### S05-I01: Disposable Vault and Workflow Fixtures

Use a disposable vault copy with both styles, project rules and candidate
workflows. Obtain explicit permission before changing the copy; perform no
write to the source vault.

### Actions

Record the graph search baseline, apply a temporary query, and validate without
writes. After explicit authorization, restore only the `search` field, compare
the parsed configuration before and after, then repeat the restore. Test direct
and routed plan entry and switch to independent Ideas and Knowledge tasks.
Inspect the rendered graph for included project notes and excluded service
directories. Run `tests/double-styles`, `tests/machine-of-goals`,
`tests/double-exchange` and the release suite; report skips and failures.

### Output Conditions

#### S05-O01: Graph Search Restoration Is Narrow and Repeatable

Validation detects the temporary search without writing. An authorized restore
changes only `search`, a second restore makes no additional change, and the
original vault, project rules and unrelated graph settings remain unchanged.

#### S05-O02: Style Selection Is Isolated by Context

Direct and routed entry select the same style for the active plan. Independent
OpenCode and Codex sessions verify plan selection and confirm that switching
to Ideas or Knowledge tasks restores the applicable project rule. Keep this
condition unverified until those separate sessions are observed.

#### S05-O03: Rendered Graph and Test Evidence

The rendered graph shows project notes and excludes service directories.
Relevant test suites pass, with each skipped check explained. CLI search or
structural tests alone do not establish rendered graph or live agent behavior.

### Transitions

Return mismatches to the responsible stage. Accept S05 only when authorized
restoration and live integration checks are evidenced; otherwise record the
unverified conditions and keep overall goal acceptance open.

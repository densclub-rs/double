---
double-repository: https://github.com/densclub-rs/double
style: double
submodule: machine-of-goals
id: plan-model-template
kind: template
status: stable
workflow-stage: plan-synthesis
interaction-language: en
artifact-language: en
derived-from:
  - ../../workflows/machine-of-goals/machine-of-goals-workflow.md
  - ../../../ideas/machine-of-goals/machine-of-goals-principles.md
---

# Template: Plan (Planning)

Set the generated artifact’s `status` to the maturity reached by its goal, following [Workflow Artifact Maturity](../../workflows/machine-of-goals/machine-of-goals-workflow.md#Workflow%20Artifact%20Maturity).

## Model Contract

- Offer relevant installed styles. Only after the owner's explicit choice,
  save `style` as a unique style ID in the generated plan.
  Omit it to follow rules. Preserve it through review, revisions and exchange
  unless the owner changes it. The template's own `style: double` is metadata.

- Name the generated document `Plan`, with heading
  `# Plan: <Goal Title> / <Branch>`. `plan-model` identifies its technical
  planning role; it does not replace the user-facing artifact name.
- Generate one short human-readable word as `id` for every new plan and
  always write it as `id: <id>` in frontmatter, including ordinary
  `plan.md` and author variants. The word must be derived from the plan's context
  and must jointly express the plan's subject, core meaning and goal. Synthesize
  these three concepts into a single meaningful word, emphasizing what
  distinguishes this plan from other variants for the same goal. A readable
  coined word is allowed. A word reflecting only one of the three is insufficient.
  Use lowercase English letters only (`^[a-z]+$`), with no spaces or hyphens;
  no digits, hashes or opaque codes. Do not turn the concepts into a multiword
  subject-action-goal name. Do not choose a random word or an unrelated dictionary word.
  Check uniqueness within the goal directory across all plan filenames before
  writing; regenerate on collision by choosing another word derived from the
  plan's context that still combines all three concepts, never adding digits.
  Keep this sole plan ID across revisions and frozen execution copies.
  Each independent new plan receives its own ID. Link the whole plan by filename.
  Do not add a duplicate `plan-id` field to a plan; neither a filename nor
  `owner-id` replaces the mandatory `id`.
- Step 03 creates an editable ordinary plan as `<goal-directory>/plan.md`,
  with its generated word as `id`. An independent parallel variant
  uses `plan-<id>.md` and the same word as its ID. Check ID/filename
  collisions before creating the variant.
- An author's own variant uses `plan<owner_id>.md`, `owner-id: <owner_id>` and
  its own generated word as `id`. Use the actual author's safe ID,
  without a hyphen after `plan`; do not infer it from the goal owner. Omit the
  optional `owner-id` when it does not apply; `id` is always required.
  Do not invent combined suffixes.
- Discovery can identify the need for independent parallel variants before
  synthesis. Create each actual variant directly in step 03, without requiring
  a prior ordinary plan or major divergence. Preserve existing files; never
  overwrite another variant. Follow the workflow's collision rule.
- `branch` identifies the logical lineage of each plan's revisions. Record its
  actual file/anchor, branch and review revision in the goal's plan table.
  Ordinary edits increment `plan-revision` in the same file with the same `id`
  and branch. A revision is not a new variant or execution
  plan version. Selectable paths/subplans may remain inside one plan; parallel
  stages and different realization media alone do not create separate plans.
- Step 04 shows a Markdown link to the actual current plan file and requests
  approval of its current contents, selected path, entry and boundaries. Do not
  put a checksum in the approval question, title, choices or normal summary.
  Compute SHA-256 internally before the request and retain that baseline with
  the decision in existing recoverable context for the pre-start change check.
  Do not add a checksum file or self-referential approval hash to this model.
- Except for the workflow’s verified status-only promotion at realization start, every model edit invalidates its previous approval for future action. Review
  the new content before executing it. Approval alone creates no execution files.
- Specify observable stage checks that can be repeated from the plan alone.
  Identify conditions that require historical evidence. Treat documentation
  as a separate owner choice; a style never selects the execution route.
- At authorized documented step 05 start, create the realization linked to the approved
  main plan; do not create a local copy. Before an incompatible change, follow the workflow's preservation decision rule.
- Stages have stable IDs (`S01`), short English names and links to their full headings.
  Immediately after each stage heading, provide a short description of its
  purpose and intended result, without a separate heading or technical slug.
- Infer each stage's expected frequency from its purpose and transitions:
  `🔹` for occasional (few passages), `♾️` for recurring (many passages).
  These qualitative types have no numeric thresholds; occasional is not a
  strict one-passage limit. Present types and transitions for user correction
  during review. Frequency is independent of automation and does not classify
  the whole plan. Explain return conditions and stop points for either type;
  a type alone never authorizes another passage.
  Identify each input/output condition as `<stage-id>-I<condition-number>` or
  `<stage-id>-O<condition-number>`, for example `S01-I01`, `S01-I02`, `S01-O01`
  and `S02-I01`, `S02-O01`. Number inputs and outputs independently within
  each stage, starting at `01` with at least two digits. Give each condition
  its own subsection under Input Conditions or Output Conditions, with its ID
  and a short name in the heading; describe it and its checks in a list, with
  nested items when needed.
  Keep these IDs in linked plans and when recording or validating conditions.
  Exit conditions cover the goal's target and success criteria. Offer documentary
  evidence first, with explicit user statements as an identified fallback.
- Every plan model contains expected transitions only: no execution
  checkboxes, progress, acceptance, execution registry, index or computed automation style.
  Facts and acceptance belong to realization/stage records. Preserve historical
  copies and follow the workflow before incompatible changes.
- Omit unused optional fields and sections. Keep metadata in frontmatter.

## Substage Structure

Apply the workflow's [Stage Subdivision During Execution](../../workflows/machine-of-goals/machine-of-goals-workflow.md#Stage%20Subdivision%20During%20Execution)
for any stage. Keep its row and show its children immediately below it:

```md
Legend: 📦 subdivided stage; 🧩 substage; ↳ nesting.
Type: 🔹 occasional (few passages); ♾️ recurring (many passages). Qualitative expectations, not permission to repeat.

| Stage | Type | Input | Output | Next |
| --- | --- | --- | --- | --- |
| 📦 [<parent-stage-id>: <parent-name>](#<parent-stage-id>:%20<parent-name>) | 🔹 | <parent-input> | <parent-output> | <external-transition> |
| ↳ 🧩 [<parent-stage-id>.1: <child-name>](#<parent-stage-id>.1:%20<child-name>) | 🔹 | <child-input> | <child-output> | <explicit-transition> |
| ↳ 🧩 [<parent-stage-id>.2: <child-name>](#<parent-stage-id>.2:%20<child-name>) | 🔹 | <child-input> | <child-output> | <parent-verification> |
```

The parent keeps its own conditions, actions and transitions. Append each child
inside the parent's stage block, not as another top-level stage:

```md
### <substage-id>: <Short English Name>

<short-purpose-and-intended-result>

#### Input Conditions

##### <substage-id>-I01: <condition-name>

- <condition-and-check>

#### Actions

- <action-with-dependencies-and-stop-points>

#### Output Conditions

##### <substage-id>-O01: <condition-name>

- <condition-and-check>

#### Transitions

- <explicit-next-child-or-parent-verification>
```

Generate each substage ID from its actual parent ID and next unused child
number. Normalize dots to hyphens only for filenames;
conditions and metadata retain dotted IDs. Use structural icons in the table,
never progress markers. Repeat the nesting rule for deeper refinement, using
bold condition labels if headings would exceed level six. Parent acceptance
requires required selected child outputs and its own integration conditions.

## Model Shape

````md
---
id: <id>
kind: plan-model
status: release-candidate
template-id: plan-model-template
project-id: <stable-project-id>
produced-by: machine-of-goals/plan-synthesis-agent
double-repository: https://github.com/densclub-rs/double
  # project-repository: <confirmed-project-repository-address; omit when absent>
interaction-language: <interaction-language>
artifact-language: <artifact-language>
goal-id: <goal-id>
branch: <branch-name>
plan-revision: <positive-integer>
  # Optional owner selection, e.g. style: precise-repr-plan
derived-from:
  - <goal-artifact-path>
---

# Plan: <Goal Title> / <Branch>

Goal: [<goal-title>](./<goal-id>.md)

## Conditions

### Initial State

- <expected-starting-state>

### Target State

- <desired-result>

### Success Criteria

- <what-establishes-goal-achievement>

## Selection and Control Boundaries

- Available paths/subplans and material differences: <when-alternatives-exist>
- Entry stages: <eligible-entries>
- Execution boundaries and required stop points: <scope-and-authority>

## Stages

Legend: 🔹 occasional (few passages); ♾️ recurring (many passages). Qualitative expectations, not numeric limits or permission to repeat.

| Stage | Type | Input | Output | Next |
| --- | --- | --- | --- | --- |
| [S01: Prepare Documents](#S01:%20Prepare%20Documents) | 🔹 | <required-state> | <expected-state> | [S02](#S02:%20Submit%20Application) |
| [S02: Submit Application](#S02:%20Submit%20Application) | ♾️ | <required-state> | <expected-state> | <stage-link-or-end> |

## <Stage ID>: <Short English Name>

<short-description-of-the-stage-purpose-and-intended-result; for a transferable stage explain what the check establishes and where its method may vary>

### Input Conditions

#### <stage-id>-I01: <condition-name>

- <condition-and-how-it-can-be-established>
  - <optional-detail>

### Actions

- <intended-action-with-dependencies-and-stop-points>
  - <optional-detail-or-subaction>

### Output Conditions

#### <stage-id>-O01: <condition-name>

- <condition-and-how-it-can-be-established>
  - <optional-detail>

### Transitions

- <condition-and-next-stage-or-stop>
````

The shape above is the default `plan.md`. For `plan-<id>.md` or
`plan<owner_id>.md`, retain the plan's generated `id` in frontmatter and
adapt optional `owner-id` and actual goal-table links under the contract above.
Retain the same `id` and logical branch across revisions. Every review,
realization plan reference identifies the actual
selected file and anchor, rather than assuming every variant uses `plan.md`.

Repeat stage blocks for actual stages with unique readable headings and matching overview links.
The sample map rows are examples. Add path/subgoal links in context only when
needed. A model change never rewrites a plan or facts of an earlier realization.

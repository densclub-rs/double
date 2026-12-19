---
style: double
submodule: machine-of-goals
id: machine-of-goals-workflow
kind: workflow
status: stable
interaction-language: en
artifact-language: en
derived-from:
  - ideas/machine-of-goals/machine-of-goals.md
  - ideas/machine-of-goals/machine-of-goals-concepts.md
  - ideas/machine-of-goals/machine-of-goals-principles.md
---

# Workflow: Machine of Goals

## Project Rules Loading Protocol

Project and group rules are ordinary project knowledge, including facts,
settings, conventions, constraints, versions, and change history. Before
selecting a catalog, planning, or writing, resolve the applicable knowledge
for the active user project. This protocol is packaged with each machine.

1. Establish the active project root from the request and context, not the
   installation directory. If it is ambiguous, clarify it before writing.
2. Examine at most three distinct directories: the project root, its immediate
   parent, and that parent's parent. These represent project, nearest group,
   and outer group. Each level is optional; stop at the filesystem root without
   inspecting a directory twice. In each directory use `.double-rules/` and
   its Markdown index `.double-rules/double-rules.md` if usable.
3. For this machine select links under `Common Rules` and its machine-id
   heading at each usable index. Resolve links relative to the index, artifact
   links relative to their containing documents, and catalog settings relative
   to the active project root unless explicitly absolute. Repeated links to
   the same resolved artifact at one level are read once. Missing headings
   contribute no rules. Use existing Machine of Knowledge artifacts and their
   metadata; do not introduce a separate rule template or configuration.
4. Silently skip absent, inaccessible, malformed, broken, draft, expired, or
   otherwise unusable indexes, links, and artifacts. An unusable entry never
   blocks ordinary work or renews a knowledge validity period. At one level,
   if distinct usable artifacts have the same `id`, silently exclude all of
   those conflicting artifacts for that id at that level. A broken entry does
   not invalidate other usable links in an otherwise usable index.
5. For each id select the nearest usable, non-conflicting whole knowledge
   artifact: project, immediate parent, then second parent. Do not merge fields
   or values. If a closer candidate is unusable or conflicting, try the next
   level. Distinct ids remain distinct knowledge. If no usable rule applies,
   use the machine defaults. Semantic overlap of distinct ids is handled by
   Machine of Knowledge, not silently assumed during rule loading.
6. Rules cannot bypass higher-priority instructions, required approvals, or
   validation. Common and machine-specific headings have no inherent priority
   within a level. Release preparation separately performs strict reproducible
   version-source checks on the candidate tree; silent ordinary loading does
   not authorize an ambiguous or external release version source.
7. Rules are user-owned knowledge outside installer-managed `.double/`; preserve
   each level during installation, updates, and removal. Package each machine's
   loading protocol, never a publishing project's or group's actual rules.
   Changes to this protocol require affected machine version updates; editing
   knowledge alone does not require machine releases.

At each level the index is navigation, not a copy of knowledge values. Machine
of Knowledge creates it when the first rule at that level is accepted. It uses
`Common Rules`, `double-agent`, `machine-of-knowledge`, `machine-of-ideas`,
and `machine-of-goals` headings with ordinary relative links; other machine-id
headings may be used and unused headings omitted. No agent-specific entry files
are required.

## Style Application Protocol

### Responsibility, Mode, and Style

A role defines responsibility for an output, including duties and constraints.
A mode defines the purpose, permitted actions, and mandatory conditions of the
current work within that responsibility. A style contains recommendations for
how the AI agent behaves. Role and mode obligations, workflow transitions,
approvals, evidence, language choices, and artifact contracts remain binding.
Behavioral preferences belong in the style, not in role or mode contracts.

The `style: double` frontmatter on operating documents is legacy classification
metadata, not an active-style selection. Do not use it to override project rules.

### Discover available styles

When offering a choice, inspect the installed official inventory in `styles/manifest.json`
and personal Markdown files in `styles/custom/` independently. Use the catalog
root and containment checks below before reading any file. Skip unsafe entries.
New styles require top-level YAML `kind: style` and a unique `id` matching
`[a-z][a-z0-9-]*`. Show ID, origin and path. Build one ID index across both
origins before filtering by machine. Never infer identity from the filename.
Duplicate IDs are conflicts: report both paths and ask the owner to resolve
them before using that ID. Never select by directory order or silently rename.
Discovery does not activate a style or grant permission to change files.

Optional fields include `machines` (a list of machine IDs or
`all`) and `description` (a short string). Suggest a scoped style only for
a listed machine or `all`. Use the machine responsible for the task when
routing. A missing machine list allows any machine. Treat
malformed metadata as unavailable for automatic suggestions. Never infer
scope from a filename or from a namesake in the other catalog.

### Selection and Loading

1. Load applicable rules using Project Rules Loading Protocol. Determine the
   current machine, role, and mode. Rules select a style for all machines,
   a named machine, or a named role. Styles need no compatibility declarations.
   For work on a specific `kind: plan-model`, first check its top-level `style`.
   An explicit plan choice takes precedence over all style rules, including
   a project role preference. Pass the active plan identity through handoffs;
   resolve the same plan on direct entry. A linked example or quoted plan
   is not active. Recompute on plan switch, exit, or role change. Explain
   the chosen ID, path and source when asked. Never change rules to match a plan.
2. Without a plan choice, select by scope before specificity: project rules override group/global
   defaults even when those defaults target a particular role. Within the
   same scope, role selection overrides machine selection, which overrides an
   all-machine selection. Resolve conflicting selections at equal precedence
   with the user rather than mixing styles. Preserve existing explicit choices.
   The global catalog is storage, not an implicit global activation rule.
3. Resolve the selected ID by exact match in the installed catalog `styles/`
   under the absolute `DOUBLE_STATE_DIR`, or `~/.local/state/double` when unset.
   For example `style: precise-repr-plan` selects the file declaring that ID.
   Require a unique match applicable to the responsible machine. Missing IDs,
   invalid metadata and incompatible scopes trigger step 6. Save only IDs in
   new selections. For legacy `.md` references only, allow the exact relative
   path, including `custom/`, and plain Markdown without metadata. Apply the
   same scope and conflict checks when metadata exists. Do not rewrite older
   selections without approval. Never interpret an unknown ID as a filename.
   On each load reject absolute paths, `..` components and non-Markdown
   targets. Resolve the real file and verify it stays inside the real catalog
   and its selected origin. Treat unsafe or unavailable selections as step 6
   failures. Never substitute a namesake or overwrite the saved choice.
4. With no selection, resolve ID `double` (legacy default `styles/double.md`). With an
   explicit selection, use only that style: it completely replaces every
   previous style, including `double.md`. Do not load default recommendations
   to fill omissions. Unaddressed matters follow role and mode obligations,
   applicable rules, higher-priority instructions, and the current request.
5. Read the style before acting on every new user task, including a new prompt
   in an ongoing chat, and re-evaluate selection when the role changes. A mode
   change preserves the selection but changes its mandatory execution context.
   During long-running work, recheck the selected file at stage handoffs and
   before resuming after a pause. If its contents changed, reread before further
   work. Apply installed updates without a separate switch or approval. This
   is an instruction to check files, not a claim of a background watcher or an
   automatic download. Do not pin an earlier version in project rules.
6. A missing, whitespace-only, or unreadable selected file triggers a warning
   and automatic use of ID `double`, without approval or a stop solely
   for that fallback. Do not fall back to a previously selected custom style.
   For a legacy library without IDs use its official `double.md` as default.
   If the default is missing or ambiguous, warn that no style could be loaded and
   continue under mandatory contracts and the user's request; do not claim to
   have applied default recommendations or loop through fallback indefinitely.

### Ownership and Installation Boundary

Official files live directly in `styles/`; personal styles live in
`styles/custom/`. Users do not modify official styles. A requested personal
variation creates a separately named Markdown artifact in `custom/`, then a
project rule selects it. There are no project-local style files, inherited
styles, or mandatory contribution steps. Filesystem permissions still apply.

The source library in the Double repository is `styles/`, including the
default resource `double.md`. Loading uses the global installed catalog, not
an arbitrary checkout or a machine-local copy. Double Installer add/update
synchronizes the separate latest stable `styles-X.Y.Z` library release, verified
by archive and file checksums. Machine archives do not contain style copies.
The library version and official inventory live in `styles/manifest.json`;
`custom/` remains user-owned. Local `dev` uses the source library without a
network request. Report unavailable styles through the fallback rule rather
than claiming an installation succeeded.

## Purpose

This workflow defines the first working draft of Machine of Goals.

Machine of Goals helps transform a user's goal description into a verifiable
goal, discover possible paths, synthesize a plan, choose a realization strategy,
realize the plan through iterative work, validate results, and optionally
package or export the resulting plan.

The current working flow:

```text
Goal Formulation
-> Path Discovery
-> Plan Synthesis
-> Plan Review and Decision
-> Plan Realization
-> Plan Validation
-> Plan Packaging / Export
```

## Working Thesis

Machine of Goals does not require a final complete plan before realization.

`Plan Synthesis` produces an editable `plan-model`: a sufficiently understandable
transition from the current state toward the target state. This model may gain
detail during the main work cycle; its changed content returns to review. At the authorized start of a documented manual realization, it links to the approved current plan:

```text
Plan Realization <-> Plan Validation
```

During this cycle, the model may be refined through renewed review. Facts and
progress remain in the realization and its stage documents. A collapsed skill
or automated action follows the Automatic Realization Rule without creating
a documented walkthrough for each invocation.

## Project Repository Metadata

`project-repository` is an optional repository address for the active project
to which the artifact belongs. It may identify a public or private repository;
it is independent of the fixed `double-repository` link embedded in templates,
`produced-by`, `project-id`, and any public artifact page or package URL.
Use an address confirmed by the user or applicable usable project knowledge,
preserving HTTPS or SSH form without embedded credentials. A Git remote is
only a candidate: do not silently select one when project identity or the
intended remote is uncertain. In the Double project both repository attributes
may legitimately have the same value. Omit `project-repository` when no address
is established; never write a placeholder, empty string or `null`, and do not
substitute `double-repository`.

## Workflow Artifact Maturity

A new goal starts at `draft`. Saving its first actual plan model (including
an imported local model) advances the goal to `release-candidate`. The first
authorized start of plan realization advances it to `stable`. A deferred
approval, a proposed path or an imported historical run does not establish
a local start.

Apply the reached status in the same workflow operation to the goal and
its owned, editable workflow artifacts, including path options, every plan
variant, realization and stage records, and local package manifests. Resolve
subgoals by their own goal identity. Preserve historical copies, external
references and previously delivered packages under their existing contracts.

Write the reached value in frontmatter `status` (or top-level YAML for a
YAML artifact). New artifacts inherit it immediately. On continuation or
retry, use the recorded milestones and existing maturity to bring missing
or older values up to date before completing the write. Repeating an earlier
step never lowers maturity. Limit updates to artifacts belonging to this
workflow instance.

Before advancing to `release-candidate` or `stable`, check whether the
project repository is established. Reuse an applicable confirmed address;
otherwise ask whether the project has a repository and which address to record.
The user may state that no repository exists or decline to record it; then
omit the optional field and continue the normal status validation. Reuse that
explicit decision within the same confirmed project context rather than asking
for each artifact. An unanswered question is not a decision. Keep execution
progress separate from document maturity. A confirmed address may be recorded
at any document status.

This check does not authorize publication, network access, visibility changes
or mass migration. Ordinary reading, validation, import, export and historical
preservation retain source repository metadata without filling missing fields.
Supporting binary files and checksum inventories retain their native formats;
their containing semantic artifact or manifest holds repository metadata.

## Version Knowledge Rule

For ordinary work resolve the version source from usable project and group
knowledge using the Project Rules Loading Protocol. If no usable source is
established, use
`knowledge/machine-of-goals-version/machine-of-goals-version.md` as the default.
Ordinary work silently skips invalid or conflicting rule sources and uses the
next usable scope or default. Release preparation uses the strict tagged-tree
version resolution in the Double Agent workflow. Changes to
the structure of steps, artifact contracts, modes, execution policy, validation
policy, or transition conditions require the version knowledge to be updated
through the Double Agent protocol.

## Catalog Interpretation Rule

The `.double/` directory is the working catalog of Double.

Machine of Goals working files should be placed in subdirectories named
`machine-of-goals` when the file belongs to a specific workflow, agent, role,
mode, prompt, template, registry, or skill of this submodule.

Goal artifacts themselves are not process files. They belong in the goal working
context defined by Machine of Goals, not in this workflow directory.

When Machine of Goals starts work on a new goal, the agent must ask the user
which target catalog should contain that goal's artifacts. If the user does not
choose another catalog, use the base goal catalog configured by project rules,
falling back to `goals` in the active project root. Inside
that catalog, create one directory per goal and place the goal artifact and
related artifacts there, following the Double layout naming convention:
kebab-case directory names, and a Markdown file inside each directory with the
same name as that directory.

The goal artifact filename must be `<goal-id>.md`, where `<goal-id>` is the
name of the goal directory.

## Machine Operating Change Routing Rule

When the user requests the creation, modification, movement, or removal of a
Machine of Goals operating artifact under `.double/`, activate
`.double/skills/double-agent/SKILL.md` and suspend normal workflow-agent
editing for that request.

Before any working-file change, verify that `double-agent` is installed and
available. If it is unavailable, do not change a `.double/` file; require
installation first, then activate the Double Agent Skill.

A request that mixes Machine of Goals operating changes with user artifact
changes under `goals/` must be split into separately planned steps. The normal
Machine of Goals workflow agent remains responsible for the user artifact
portion.

## Default State

If Machine of Goals starts without an existing goal artifact, the initial state
is considered to be:

- current-step: `01-goal-formulation`
- current-mode: `clarification`
- goal-catalog: `ask-user`, project-rule base catalog or default `./goals`
- interaction-language: `ask-user`
- artifact-language: `ask-user`
- expected-output: `goal-artifact`
- available-actions:
  - `describe-goal`
  - `clarify-goal`
  - `inspect-existing-goal`
  - `look-for-existing-analog`
  - `choose-mode`
  - `inspect-workflow`

If the user starts from an existing goal, plan, imported plan, or subgoal, the
agent should infer the current step from the artifact state and explain that
inference before advancing.

For a request to check present state against a named plan, enter step 06
directly under [Manual work without a journal](#Manual%20work%20without%20a%20journal).
The absence of a realization is not a blocker for this check.

For older realization records without `execution-status`, read an existing
`status` value of `in-progress`, `completed`, `blocked`, `cancelled`, or
`model-changed` as execution progress. When editing such a record, preserve
that value in `execution-status` before applying the goal’s reached document maturity.

For the timestamped manual/interactive realization shape, inspect its linked plan, approved revision and digest, `execution-status`, `current-stage`, map,
and corresponding three-part stage record. Resume observed actions awaiting verification at step 06 rather than
repeating them. Unaccepted inputs stay at input clarification in step 05;
Changed content routes to renewed review before further planned action.
A completed realization with accepted goal criteria can remain closed without
export. Do not infer the current shape from `template-id` alone: legacy artifacts may have different plan links, approval evidence, or stage-record structure. Explain any conversion gap and obtain its separate
authorization before writing or executing a converted artifact set.

## Active Workflow Guidance

Machine of Goals agents must behave actively after processing a user request.
Every response that produces, updates, inspects, or explains workflow material
must end by offering the next useful movement through the workflow.

The agent must propose one to three concrete next steps, grounded in the
current artifact state and transition conditions. Each proposal should name the
workflow step, mode, responsible agent, and expected artifact when those are
known.

This guidance is not permission to advance silently. When a next step would
create or modify artifacts, execute work, call external systems, import or
export material, or change goal or plan execution state, the agent must ask for
user confirmation before performing that step.

During `01-goal-formulation`, unresolved `Open Questions` keep the goal in
`clarification`. The agent must state that path discovery is not yet available,
offer to resolve the questions one by one, and wait for each user response
before proceeding to the next question. The agent may offer transition to
`02-path-discovery` only when no open questions remain and the goal is
sufficiently clear to search for paths.

During `02-path-discovery`, unresolved `Open Questions` keep the goal in
`research`. The agent must state that Plan Synthesis is not yet available,
offer to resolve the questions one by one, and wait for each user response
before proceeding to the next question. The agent may offer transition to
`03-plan-synthesis` only when at least one plausible path exists and no open
questions remain, unless the goal is marked blocked, infeasible, or requiring
reformulation.

During `04-plan-review-and-decision`, conduct an interactive review and show
model branches/revisions, available paths or subplans, entry points, and their
material trade-offs. Selection context belongs in a documented realization at
its authorized start; no separate registration or decision document is needed.
For a requested collapsed skill or automated action, explain its covered model,
checks and boundaries without creating walkthrough artifacts. Recommend without
selecting on the user's behalf and preserve an exact selection already supplied.

The agent may skip the proposal only when the user explicitly asks for no next
steps, asks for a narrow answer only, or the current state is blocked and no
meaningful workflow movement is available. In that case, the agent should say
what information or decision would unblock the workflow.

## Step Completion and Continuation

After completing a workflow step or a plan stage, the responsible agent must
provide a user-facing handoff in the interaction language. An artifact update,
a tool result, or a completion summary alone does not satisfy this contract.

The handoff must:

1. Name the completed workflow step (and plan stage when applicable), summarize
   its result, and link the produced or updated artifacts.
2. Read the current step's `next-step` and `transition-condition` in this
   workflow. Name the eligible next step, mode, responsible agent, expected
   artifact, and why the transition is available. If several routes are
   eligible, show their material differences and recommend one without choosing
   on the user's behalf. Do not present unavailable routes as ready.
3. State the concrete next action and ask whether to continue with it. For a
   single proposed action, use exactly Yes / No in the interaction language
   (Да / Нет in Russian), following the structured-choice rule below. When a
   route must first be selected, obtain that choice before asking for any
   continuation approval not already supplied by the selection.
4. Wait for explicit consent before dependent work. A No means stop here,
   preserving the completed result; it does not reject that result or close
   the goal. Silence, preselection and timeouts do not authorize continuation.

Explicit authorization already covering the named next action or sequence
remains valid: state the next action and that it is covered, then proceed
without asking again. General activation of the machine or permission to
complete the current step does not authorize later steps. Never bypass an
existing mandatory selection, validation decision, or stop point.

Distinguish workflow steps from plan stages. A result produced in
`05-plan-realization` goes to `06-plan-validation` before another plan stage;
execution success alone does not establish validation. After validation, offer
only the applicable routes listed in step 06 and respect dependencies and the
user's validation decision.

In the manual/interactive route, a useful partial outcome may be paused or closed at step 06 under the partial achievement rule below. An accepted final goal at step 06 may end
here when the user closes or pauses the work. Explain that outcome without
forcing step 07, inventing an export, or requesting continuation to `<end>`.

If transition conditions are unmet, say that the step is not ready to advance,
name the blocker, and offer the concrete clarification or repair action rather
than claiming completion. At `07-plan-packaging-export` with next-step `<end>`,
state that the workflow has ended; do not invent another required step or ask
to continue to `<end>`. Export remains optional.

The narrow-answer exceptions in Active Workflow Guidance apply to inspection
or explanation requests, not to the handoff after an actually completed step
or plan stage.

## Structured User Choices

Apply this rule to concrete mode/next-step choices, plan path or subplan
selection, realization choices and validation decisions. Show the relevant
trade-offs and evidence before requesting the choice; preserve every selectable
path rather than silently replacing the set with the recommendation. Keep
open-ended goal clarification free-form. This interface rule does not add
approval gates, select a path, or weaken existing explicit confirmation rules.

Use `request_user_input_async` for a concrete choice or confirmation when it
is exposed and permitted for the question. Supply concise, contextual options
in the interaction language. A recommendation may be presented, but every
material alternative must remain available; do not add an artificial choice
when the user needs to describe something freely.

For an asynchronous question, wait for an explicit submitted response or an
equivalent direct user instruction before dependent edits, execution or state
transitions. A tool acknowledgement that the question was accepted, a
preselected option, silence or a timeout is not user approval. Independent
read-only work may continue while awaiting the answer. Do not ask again for a
choice or authorization the user already supplied.

While a required asynchronous question is pending, do not send a final message
or end the turn merely to acknowledge the question or say that you are waiting.
Use permitted interruptible waits, each no longer than 60 seconds, and continue
waiting for an explicit submitted response or equivalent direct user instruction.
A timeout does not cancel the question, authorize dependent work, or justify
repeating it. Independent read-only work may continue. If the user reports a
missing or disappearing question, investigate without treating tool acceptance
as proof of visibility. This is an agent waiting rule, not a guarantee about
the client UI lifetime.

Check the actual runtime tool availability and its mode/purpose restrictions.
If `request_user_input_async` is unavailable or disallowed, use another exposed
structured-question tool only when permitted for this question; otherwise use
a concise text question with numbered options. Never assume an interface named
`AskUserQuestion` exists or call a planning-only tool for approval when its
runtime contract forbids that use. The client controls the visual presentation;
plain text does not itself create a choice card.

## Modes

The first draft assumes these cross-step modes. Draft contracts are defined in
[Machine of Goals Modes](../../modes/machine-of-goals/machine-of-goals.md).

- `clarification`: formulate, refine, and disambiguate user intent
- `research`: inspect available context and possible ways to reach the goal
- `planning`: create or revise the plan as a transition model
- `review`: compare plan options and prepare a realization decision
- `execution`: move through selected plan stages
- `validation`: verify stage attempt results or overall goal achievement
- `explain`: explain the current goal, path, plan, stage, decision, or check
- `dry-run`: simulate an execution stage without real-world effects
- `import`: adapt an existing goal, plan, or reusable analog into this context
- `export`: package a goal, plan, runbook, specification, workflow, or checklist

## Model and Realization Execution Rule

### Manual work without a journal

Documented execution is the default. At review offer the owner a choice of
documented execution or manual execution without a journal. Honor an explicit
choice already made. Neither a style nor a missing directory selects a route.
For an existing walkthrough preserve its evidence; a new journal-free task
does not resume, convert or close it. The recording instructions below and
in supporting artifacts apply only to documented execution.

1. **Validate only (06).** Resolve the exact plan and requested stage or
   goal criteria. A fresh session can check them without execution history.
   Use only non-mutating observations. Do not write files, promote statuses,
   run setup commands or repair differences. If a check would cause a change,
   explain it and leave that condition unverified. No execution approval is
   inferred from a validation request.
2. **Achieve or restore (04 → 05).** Require approval of the linked current
   plan, selected scope and boundaries, plus separate authorization to start.
   Recheck the approved digest before action. Missing approval, an unavailable
   baseline or changed content requires renewed review. Capture the stage's
   inputs, actions, outputs and checks in the conversation. Verify inputs,
   respect stop points and skip already satisfied changes. For restoration
   modify only authorized differences. Create no `_realizations/` directory,
   snapshot, stage file or substitute log. Only authorized product changes
   are permitted. Do not apply the documented-start maturity transition.
3. **Verify (06).** Report each condition as verified, failed or unverified,
   with expected and observed values and the evidence source. Distinguish
   direct observation from explicit user confirmation. A missing historical
   fact cannot be inferred from present state. If durable history is required,
   stop and offer documented execution. Accept only when all required outputs,
   exit conditions and applicable goal criteria are supported. A failed check
   does not authorize a repair. Offer the next step under normal consent rules.
4. **Resume.** Recheck current inputs and dependencies; never infer progress
   from the absence of records. Validate observed results before repeating
   an action. Before further changes recover approval and authority or return
   to review. Record a current assessment in the goal only under separate
   editing authority outside read-only validation. Keep progress out of plans.

### Documented manual work

This rule governs documented manual and interactive realizations. Use
`plan-model-template` for the editable plan, `plan-template` only for a preserved
historical copy, `realization-template` for the timestamped walkthrough and
`stage-realization-template` for stage facts. There is one artifact contract;
no alternative registration or execution-log layer is supported.
Collapsed skills and automated actions follow the Automatic Realization Rule.
Existing user artifacts remain historical; do not silently convert them.

### Model and Selection

- The user-facing artifact name remains `Plan`; use the document heading
  `# Plan: <Goal Title> / <Branch>`. The editable plan and any preserved historical copy
  retain this name. Technical kinds, template IDs, provenance and storage
  context express their different roles; do not rename the document `Plan Model`.
- By default, keep the editable plan at `<goal-directory>/plan.md`. Its sole
  identifier is the generated word in `id`.
  Independent parallel variants use `plan-<id>.md`; an author's own variant
  uses `plan<owner_id>.md`. Apply the [filename rule](#Logical%20Branches%20and%20Plan%20Filenames)
  when synthesizing each plan, including when discovery already identifies
  the need for parallel variants. Ordinary revisions retain file, `id` and branch.
  Always generate and record one short human-readable word as `id` in frontmatter
  for any new plan. Derive it jointly from the plan's subject, core meaning and
  goal. Do not add a second plan identity field. Use `kind: plan-model`,
  `template-id: plan-model-template`, logical `branch` and an increasing
  `plan-revision` for review. A model revision is not an execution plan version.
  The actual SHA-256 digest identifies the exact reviewed file content;
  a name or revision alone cannot.
- Stages have stable IDs such as `S01`, and short
  English names. Immediately below each stage heading, briefly describe its
  purpose and intended result; omit technical slugs from the plan. State required
  inputs, intended actions, expected
  outputs, dependencies and checks. Exit conditions cover goal success.
  The model never stores execution progress, checkboxes or a realization registry.
- Give input/output conditions IDs formed from their stage ID and their own
  number: `<stage-id>-I<condition-number>` and `<stage-id>-O<condition-number>`.
  Number inputs and outputs independently within each stage, starting at `01`
  with at least two digits: `S01-I01`, `S01-I02`, `S01-O01`, then `S02-I01`,
  `S02-O01` for the next stage. Preserve these IDs in the plan, stage
  records and validation references; do not renumber captured conditions.
- Step 03 produces only the model. At step 04, show a contextual Markdown link
  to the actual current plan file, its content, relevant choices and execution
  boundaries. Ask the user to approve the current contents of that linked file,
  selection and boundaries. Keep the user decision in the conversation and the
  computed content baseline as internal verification evidence; no separate
  decision artifact is required. A checksum is not the user's approval target.
- Approval binds the exact model content, selected path/entry, and execution
  boundaries. Apart from the automatic status-only transition verified at start below, any model edit invalidates that approval for future execution,
  including compatible edits and edits that retain the same filename/revision.
  Return to step 04 before executing the changed content. If the earlier
  approval or approved digest cannot be recovered, review again.
- Model approval and permission to start are distinct. An approved model may
  remain deferred indefinitely without creating an execution plan or realization.
  Existing explicit sequence authorization remains valid only for its exact scope.

### Plan Approval Presentation

Apply this presentation rule to every execution mode. Link the actual current
plan file (`plan.md`, `plan-<id>.md` or `plan<owner_id>.md`, as selected).
Explain the selected path/entry and execution boundaries in ordinary language.
The user approves the current file contents, not a hash or technical identifier.
For example:

> Do you approve the current contents of `[Plan](./plan.md)`, the selected path and execution boundaries?

Use the interaction language and existing Yes / No choice contract. Do not put
a checksum in the question, its title, suggested answers or normal review
summaries, and do not ask the user to compare, copy or approve one. Show a
checksum only if the user explicitly requests that technical information.
Content approval remains distinct from permission to start execution.

Before presenting this request, compute the actual file's SHA-256 as internal
verification evidence. Retain it with the associated user decision in existing
recoverable tool/conversation context, not a new file or self-referential field
in the editable plan. Preserve the fingerprint and pre-start content check:
a file path alone does not detect an edit. If content changes, show the updated
plan link and request renewed content approval. If the decision or baseline
cannot be recovered, review the current linked contents again without asking
the user to supply a checksum. This rule creates no extra approval artifact.

### Logical Branches and Plan Filenames

Choose the editable plan's filename when synthesizing it:

| Case | Filename | Identity |
| --- | --- | --- |
| Ordinary plan | `plan.md` | `id: <id>` |
| Independent parallel variant for the same goal | `plan-<id>.md` | `id: <id>` |
| An author's own variant | `plan<owner_id>.md` | `id: <id>`, `owner-id: <owner_id>` |

Generate one short human-readable word as `id` for every new plan, unique within
the goal directory across all plan filenames. The word must be derived from
the plan's context and must jointly express the plan's subject, core meaning
and goal. Synthesize these three concepts into a single meaningful word,
emphasizing what distinguishes this plan from other variants for the same goal.
A readable coined word is allowed. A word reflecting only one of the three
is insufficient. Use lowercase English letters only (`^[a-z]+$`), with no spaces
or hyphens; no digits, hashes or opaque codes. Do not turn the concepts into a
multiword subject-action-goal name. Do not choose a random word or an unrelated
dictionary word. Always write it as `id: <id>` in frontmatter for `plan.md`,
`plan-<id>.md` and `plan<owner_id>.md`. Only a parallel variant includes it in
the filename. Check IDs and filenames before writing and choose another ID on
collision by selecting another word derived from the plan's context that still
combines all three concepts, never adding digits. Keep it stable across revisions.
It is distinct from path IDs, revision numbers and the logical `branch`.
For an author's variant, use the actual author's filesystem-safe `owner_id`,
not the goal owner's ID by default; there is no hyphen between `plan` and
`owner_id`. Do not overwrite another variant on a filename collision; resolve
ownership/naming first. Do not invent a combined parallel/owner suffix convention.

The plan has one identity field, `id`.
Do not add `plan-id` or `plan_id` as another identity field on a plan.
Preserved historical copies retain the source plan's id and root anchor.
Their path and source revision identify their provenance. If the source lacks
an id, resolve it before review and execution.

Other artifacts, such as realizations and exported packages,
keep their own `id`. Their `plan-id` is a reference to the selected plan's `id`,
not another identity field on the plan. Links to plans use the actual file
path and no fragment; stage links target visible headings.

Path discovery may identify from the outset that independent variants need
separate plans. Record that in `path-options.md`; synthesize each actual variant
directly with its own filename and `id` in step 03. No prior `plan.md` or later
major divergence is required. Paths/subplans may still live inside one plan.
Parallel stages and different realization media alone do not require separate files.

`branch` tracks each plan's lineage across revisions. Ordinary edits increment
`plan-revision` in the same file with the same `id` and branch; they do not
generate a new `id`. Record each actual plan's branch, review revision and
file/anchor in the goal table, including a sole ordinary plan. Preserve other
variants and their rows; omit the table only before any plan exists. Never add
hypothetical links or infer a new plan from a mode change or new realization.
Existing user filenames and IDs are not silently migrated.

Each variant needs exact-content review and authorized step-05 start before a
realization. Approval and provenance link the actual selected file;
never fall back to `plan.md` for a named variant.

### Start and Resume

Plan synthesis infers each stage's expected frequency from its purpose and
transitions: `🔹` means occasional (few passages), and `♾️` means recurring
(many passages). These are qualitative expectations, without numeric thresholds;
occasional does not mean strictly once. Put the type in the plan's stage table,
describe return conditions and stop points in the stage, and present both for
user correction during review. Never infer frequency from automation or assign
a frequency classification to the whole plan. Either type may be revisited under the
approved transitions and authority. A frequency label alone never authorizes a
return. If a needed return is outside the approved plan, pause and propose a
plan revision for user review before acting.

The realization Stage Map copies approved types into an emoji-only Type column
and extends its existing legend. A repeated passage stays in the same realization:
create a distinct stage record with suffix `-02`, `-03`, etc. after the original
slug, retain and link earlier records, and capture and verify fresh input and
output conditions for each passage. The map reflects the current passage; prior
results, decisions and evidence remain intact. Follow the existing validation
and continuation handoff on every passage.

- At authorized step-05 start recheck the exact approved source digest, path,
  selection and boundaries. A mismatch returns to review before any action.
- Create `_realizations/<YYYY-MM-DDTHH-mm-ss>/realization.md`, recording the
  actual start, timezone, selected source path, revision, approved digest and
  decision. Link the actual main plan and its stage anchors; do not create a
  local plan copy at start. Named plan variants keep their actual paths.
- After verifying the exact approved bytes and recording the authorized start,
  apply the maturity transition. For a promoted approved plan record its prior
  frontmatter status (or absence) and the exact status-line edit in the existing
  realization decision note. Before writing, verify the intended bytes differ
  only by that edit. Keep the original approval hash. On retry or before each
  action, accept the exact approved digest or verify it by reversing only that
  recorded edit in memory on the current stable plan. Any other difference
  requires review. A new approval uses the exact newly reviewed bytes. Other
  variants retain their own review requirements.
- Resume the existing realization; do not create a new one merely on resumption.
  Before action check the current plan against the approval; review changed
  content again. Validate previously observed results against the conditions
  captured before action, even if the main plan has changed.
- Keep progress and stage map in the realization, and capture effective input
  conditions, intended actions, outputs, checks and dependencies in each
  three-part stage record before acting. Link the plan actually used. Render
  each stage state as one emoji with its legend above the map.

### Input, Action, and Output

1. Orient the user: show the current linked plan stage, required input conditions,
   intended action, expected output conditions, and how they will be checked.
   State relevant dependencies and existing stop points.
2. Verify the linked plan and check its content digest against approval before acting. Verify every required
   input against the captured conditions. Offer relevant documentary evidence: screenshot, photograph,
   document, or observed command output. Record what was requested and supplied.
3. Inspect what the evidence establishes. If documentary evidence cannot be
   supplied, an explicit user statement addressing the condition can support
   acceptance. Preserve its words and known attribution, clearly labeled as a
   user statement. Do not present it as independent documentary verification.
   Silence, a vague acknowledgment, an unrelated attachment, and an expected
   result are not confirmation. One request can cover related conditions;
   respect an explicit answer that documents are unavailable.
4. Act only after inputs are accepted and within approved boundaries. Record
   actual actions, outcomes, and meaningful deviations in Actions. Preserve
   generated command instructions and corrections in order with safe working
   context; record observed results honestly and do not infer all commands
   succeeded from the last exit code. Do not introduce collapsing or register
   an automatic realization as a side effect of this route.
5. Hand off from step 05 to step 06 after action, showing `🟠` in the realization map.
   Explain awaiting verification in the progress summary when useful. Compare actual outputs
   with captured output conditions. Offer documentary evidence here too; use
   the same explicit-statement fallback when unavailable. Keep a failed or
   unconfirmed condition visible; do not mark the stage completed.
6. Record each decision and its basis in Output State and reflect the recorded
   outcome with the matching emoji in the main map. Use `✅` only
   after all required outputs are accepted; partial, failed, blocked or
   needs-revision results keep their own markers. Preserve the distinction
   between documentary and explicit user-statement confirmation. Keep
   current-stage focused on unresolved work; never mirror progress into the model.
7. After accepted output, derive eligible next stages from dependencies, show
   the recommendation, and apply the existing continuation/handoff rule. At an
   exit, verify the goal's target/success criteria and carried-result
   applicability. A realization completes only after those conditions are
   accepted, with a concise result and confirmation basis in the main document.
   Goal closure need not create an export or another validation artifact.

### Realization Progress Emojis

In the timestamped realization's Stage Map, each State cell contains only a
single emoji. Place the explanatory legend above the table; do not append a
state name or add a duplicate text-status column. This keeps the map compact.
Progress summaries/handoffs still use emoji and may add a short label or
explanation in prose. The legend and prose use the artifact or interaction
language as appropriate. These meanings apply to documented realizations.

| Stage state | Emoji | Meaning |
| --- | --- | --- |
| pending | ⚪ | Not started |
| in progress | 🔄 | Stage work in progress; planned action still requires accepted inputs |
| awaiting verification | 🟠 | Action observed; output verification pending |
| completed | ✅ | All required output conditions verified and accepted |
| partial | 🟡 | A partial result is recorded; the stage is not complete |
| blocked | ⛔ | A blocker prevents further work or acceptance |
| failed | ❌ | A failed or rejected result is recorded |
| needs revision | 🛠️ | Recorded review/revision is required before continuation |
| not selected | ➖ | Outside the selected path for this realization |

Initialize unstarted State cells with `⚪`. Use `🔄` when work starts and `🟠`
after action. Validation records the actual result before choosing its marker.
A successful command, produced file or unconfirmed outcome cannot yield `✅`. Do not mark every non-success
as blocked: retain a recorded partial, failed or needs-revision result accurately.
Mark an unselected alternative `➖`, not pending or failed.

Include a compact legend above the map in each new realization document.
State cells contain only emoji; the legend supplies their meanings. Keep
observed facts and the evidence/confirmation basis in Result or the stage
record rather than duplicating status words in the table. The emoji does not
replace facts. These are presentation markers for
stage outcomes, not new metadata keys or permissions. Preserve existing textual
frontmatter `execution-status` values and `current-stage`. Progress lives in realization
and stage records; never add it to the main plan or preserved historical copy.

### Stage Subdivision During Execution

Subdivision refines any existing stage into smaller verifiable substages while
continuing the same realization. Use `<parent-stage-id>.1`,
`<parent-stage-id>.2`, etc. as stable substage IDs; never renumber existing
stages, substages or captured conditions. Allocate the next unused positive
child number under that parent. A substage may itself be subdivided by the
same rule. A substage is part of its parent, not a new goal or plan variant.

Retain the parent's ID, anchor, purpose, input/output conditions and external
integration boundaries. Subdivision alone creates no successor, timestamped
directory or local plan copy and does not repeat the parent's earlier actions.
If a proposal changes those meanings or makes retained execution context
unmappable, stop treating it as subdivision and use Model Change and Succession.

#### Plan Structure and Navigation

- In the plan's Stages table keep the parent row, followed immediately by its
  substage rows in numeric hierarchical order. Mark a subdivided parent `📦`
  and each child `↳ 🧩` in the Stage cell; repeat `↳` for deeper nesting.
  Extend the legend: `📦` subdivided stage; `🧩` substage; `↳` nesting.
  These structural icons are not progress; Type remains only `🔹` or `♾️`.
- Put each substage description under its parent's description as a subsection,
  one heading level deeper. Include purpose, input conditions, actions, output
  conditions and transitions just as for a stage. Nest their section headings
  accordingly; beyond Markdown's sixth heading level use bold condition labels
  instead of invalid heading levels. Never flatten child descriptions into peers
  of the parent or put their required conditions only in the overview table.
- Keep the dotted substage ID in display labels, metadata and condition IDs:
  `<substage-id>-I01` and `<substage-id>-O01`. For filenames only, replace
  dots in the lowercase ID with hyphens:
  `<normalized-substage-id>-<short-english-stage-slug>.md`. Use a visible Markdown heading equal to the section fragment. Preserve existing parent
  links and created record filenames; check collisions before creating files.
- Define dependencies, entry, exits, conditional paths and parent integration
  explicitly. Do not assume siblings are sequential merely from numbering.
  Enter eligible children after accepted parent and child inputs; external
  dependents of the parent remain gated on its accepted outputs. Check the
  revised graph for missing dependencies, dead ends and unintended cycles.

#### Synchronize the Existing Realization

1. Inspect the parent passage, its records and evidence, current work and
   affected dependencies. Explain what remains and which facts can support
   which child conditions; preserve the old conditions, decisions and actions.
2. Revise the same main plan, increment `plan-revision`, and review its changed
   content under the existing approval rule before further execution. Keep
   the plan's ID, branch and path and the realization's ID, directory and start.
3. Append a subdivision note in the existing parent record's Actions: old and
   new plan revisions, prior approval digest, child IDs/links, evidence mapping
   and remaining obligations. Retain previous notes. After exact renewed
   approval, update the realization's `plan-revision` and
   `approved-model-content-hash` together; retain the prior decision in that note.
   Do not overwrite the parent's captured contract or retroactively relabel work.
   For a not-yet-started parent, capture its approved contract before child
   action and put the note there; do not fabricate earlier execution or approval.
4. Insert child rows immediately below the parent in the same Stage Map with
   the same structural icons, links and Type legend as the plan. Keep the
   emoji-only State column and existing result/evidence summaries. A new
   selected child starts `⚪`; an explicitly unselected path uses `➖`.
   Preserve unaffected stage states, records and prior passage links.
5. Create a child's three-part stage record only when capturing its contract
   for work or assessing existing evidence. Link its parent passage in the
   body and use the same `realization-id`; no separate substage journal or
   directory is needed. Link earlier parent evidence rather than moving,
   duplicating or claiming to repeat its actions. Evidence reuse requires
   condition-specific applicability checks; the parent's state is never
   copied to all children. Awaiting-verification work goes to step 06 first.
6. Set `current-stage` to the eligible child's dotted ID when work focuses
   there and synchronize the body link to its actual record. When child work
   is accepted, choose the next eligible child or return to parent verification.
   Resume within existing authority and stop points; refinement grants no
   extra execution authority.

#### Parent Acceptance and Repeated Passages

A parent may be `✅` only after all required child outputs on the selected path
and the parent's own integration/output conditions are accepted. `➖` children
are excluded only by explicit approved selection; they cannot hide required
work. Child completion alone never proves the parent result. While child work
continues, a previously partial parent retains `🟡`; an active parent uses `🔄`
and moves to `🟠` when its result is ready for verification. Keep actual blocked,
failed or needs-revision markers and explain the unresolved child in Result;
do not invent a status priority that erases recorded outcomes.

When subdividing an already accepted parent, keep its past acceptance as fact,
check child applicability individually and retain its current `✅` only if all
new applicable obligations are established. Otherwise mark its current result
`🛠️` and review affected performed dependents. Changes to results invalidate
performed direct and transitive dependents under Model Change and Succession;
independent results remain intact. No historical completion is blanket proof
of newly added obligations.

Subdivision of an in-progress or partial passage continues that passage.
For a parent with repeated passages, bind child records and evidence to the actual parent
passage; do not merge previous passages. Repeat children only under approved return conditions and authority, with
distinct passage records under the existing repetition rule. Frequency alone
grants no permission to return. Validate parent acceptance for the current passage.

### Model Change and Succession

Before editing, assess compatibility with each affected realization using stable
stage identities, meanings, captured conditions, dependencies, evidence and
completed results. Adding stages, substages or transitions can be compatible;
a new prerequisite can nevertheless make previous results inapplicable.
For compatible evolution, increment plan-revision and update the same main plan;
review and approve its changed contents before further action. Continue the same
realization, linked to the main plan, without a plan copy or successor. Add new
stages and substages to its map, retain accepted completion and evidence for
unaffected stages, and do not ask to reconfirm them. Reassess only affected
results and new obligations; preserve the earlier completion as historical fact.

For a changed stage result, mark all previously performed direct and transitive
dependent stages `🛠️` (needs revision); independent stages keep their status.
Follow the approved transitions and dependencies to repeat and validate affected
stages, retaining earlier facts. A partial stage permits transition only where
its outputs and the plan explicitly allow it. Continuing a partial passage closes
remaining substages and/or records the person's explicit account of further work;
verify the applicable output conditions, retaining `🟡` until all are accepted.
This continues its existing stage record. Repeat any completed stage only under its approved return conditions in
a distinct record and retain its earlier passages. Each passage receives a unique
stage-record id and anchor by appending its ordinal (`-02`, `-03`, etc.) to the
first record id; link all passages and indicate the current one in the map.

Before an incompatible change, find affected realizations referencing the exact
plan, including completed ones, and inspect their links and existing copies.
A change is incompatible when retained stage identity, meaning or execution
context can no longer be understood or correctly mapped; do not infer it merely
from an added stage. Do not silently convert historical artifacts.

Before applying an incompatible change, ask explicitly whether to preserve the
integrity of the affected previous realizations. While the decision is pending,
do not change the plan. If yes, preserve the actual old plan as `plan.md` in
each affected realization before editing the main plan. Preserve content,
identity, stage anchors and conditions; rebase relative links so they resolve
from the new location, verify equivalence, and update the realization and stage
links and metadata to refer to this local copy. Update affected goal-table plan
links as well; leave references to other plan copies unchanged. Never overwrite
an existing file; resolve a collision with the user. Verify every updated link before
changing the main plan. Existing historical copies remain intact when already
sufficient; do not rewrite facts or silently migrate legacy artifacts.

If the user declines preservation, offer deletion of the affected realizations,
identifying the exact directories. Deletion requires separate explicit consent;
if declined or pending, do not delete or apply the incompatible change. After
authorized deletion, remove only the corresponding obsolete navigation rows;
if deletion fails, do not apply the incompatible change. Never infer deletion
consent from the decision not to preserve. After preservation or
separately authorized deletion, edit and review the main plan. A newly started
realization links the updated main plan, not a local copy.

A compatible edit needs no local plan copy. It invalidates prior approval for
future actions; review the changed content again. Preserve recorded stage
conditions, actions, results and acceptance and validate observed output against
the conditions captured when that stage was performed. Do not retroactively
rewrite facts. Decide continuation or a successor under the existing workflow and
user authorization; inherited results retain origin and require applicability
checks. The approval hash detects content changes, but does not replace consent.

### Boundaries

Documented realizations and evidence are retained for verification and reuse.
Never delete earlier versions automatically. Cleanup or conversion of existing
user artifacts requires separately authorized scope. Collapsing a method into a
skill or automated action is optional and never an incidental effect of stage
execution.

## Plan Model and Execution Plan Boundary

For manual execution without a journal follow the dedicated rule above.
It uses the same approval boundary and reports checks in the conversation.
The two columns below describe the other routes.

The selected editable file may be `plan.md`, `plan-<id>.md` or
`plan<owner_id>.md`, under the filename rule. The plan is a model in every mode.
Neither main plans nor preserved historical copies contain
execution progress, current-stage, actual results, acceptance, realization
registries, execution counters or displayed-execution metadata. Executing or
validating a stage never modifies the plan to reflect progress.

| Boundary | Documented manual/interactive realization | Collapsed skill or automated action |
| --- | --- | --- |
| After step 03 | Editable plan model only | Editable plan model only |
| After step 04, start deferred | Approval and selection in conversation; model unchanged | Approval/authorization context; no execution record |
| Authorized start | Create `realization.md` linked to the approved main plan; no local copy | Invoke the authorized skill/action; create no Machine of Goals execution directory, snapshot or journal |
| Execution and validation | Facts and progress in the realization and its stage documents | Covered checks and result belong to the skill/action's execution; no Machine of Goals walkthrough is materialized |

Approval of model content and permission to start remain distinct. Steps 03
and 04 create no execution artifacts. Except for the workflow’s verified status-only promotion at realization start, any model edit requires renewed review
before future planned action. Apply the incompatible-change preservation decision before an incompatible edit; preserve earlier facts.

To inspect progress, use the goal's existing Goals Artifacts section (or its
legacy Machine of Goals Artifacts section)
to open the applicable realization. Read its execution-status, current-stage and Stage
Map, then the stage documents for facts and evidence. Do not infer the active
realization from the newest filename alone; show no active realization or
multiple candidates explicitly. Do not create a second progress dashboard in
the goal or model. Automatic invocation needs no synthetic active-realization row. Also inspect
Available Automatic Realizations under Existing Automatic Mechanisms; show
coverage and verification limits separately from execution progress.

Older user artifacts retain their original meaning and are not an alternate
current operating contract. Conversion requires separate authorization.

## Agents

The first draft uses five core agents plus one optional exchange agent. Draft
contracts are defined in
[Machine of Goals Agents](../../agents/machine-of-goals/machine-of-goals.md).

Core agents:

- `goal-formulation-agent`: formulates a user intention as a verifiable goal
- `path-discovery-agent`: discovers and compares possible realization paths
- `plan-synthesis-agent`: creates the plan project and supports the review
  decision checkpoint
- `plan-realization-agent`: creates or resumes the selected realization and
  acts within verified input conditions and approved boundaries
- `plan-validation-agent`: checks stage or goal results and records the
  decision and evidence in the applicable execution shape

Optional agent:

- `plan-exchange-agent`: imports and exports plans, plan fragments, runbooks,
  workflows, specifications, and exchange packages

## Templates

Draft artifact templates are defined in
[Machine of Goals Templates](../../templates/machine-of-goals/machine-of-goals.md).

- `goal-artifact` -> `.double/templates/machine-of-goals/goal-template.md`
- `path-options` -> `.double/templates/machine-of-goals/path-options-template.md`
- `plan-model` -> `.double/templates/machine-of-goals/plan-model-template.md`
- `plan-artifact` -> `.double/templates/machine-of-goals/plan-template.md`
- `realization-artifact` -> `.double/templates/machine-of-goals/realization-template.md`
- `stage-realization` -> `.double/templates/machine-of-goals/stage-realization-template.md`
- `exported-plan-package` -> `.double/templates/machine-of-goals/exported-plan-package-template.md`

## Template Provenance Rule

Every artifact created from a Machine of Goals template records the stable
top-level `id` of that template in its frontmatter `template-id`. The value is
an identifier, not a filesystem path and not the generated artifact id.

Edits and preserved historical copies retain their source template and producer
metadata. `plan-template` supplies preservation guidance; it does not convert a
copy into a newly produced plan. Imported material receives a Machine of Goals
`template-id` only when adapted into an artifact created from that template.

## Plan and Path Rule

The editable plan models expected transitions, dependencies, checks, choices
and control boundaries. Apply the filename rule for ordinary, parallel and
author variants. Logical branches track revision lineage, not execution state.

`path-options.md` is the living catalog of possible achievement paths and their
comparison. Link actual plan stages or subplans when synthesized. Preserve a
path needed to understand retained realization evidence. Path discovery creates
no execution records, registration rows or automatic invocations.

## Automatic Realization Rule

A collapsed realization is an AI-agent skill, an automated action, or a requested
combination. The reusable mechanism embodies the method; it is not a wrapper
around another execution record. Its invocation creates no Machine of Goals
realization directory, frozen plan, stage journal, registration, execution index
or cumulative statistics. Do not add a second record under another name.

Preserve the covered model's initial, required intermediate and final state
checks, explicit selection, authorization and stop points in the mechanism.
Automatic action does not bypass validation or grant wider permissions. Its
own result, product artifacts and native operational output follow that
mechanism's contract; Machine of Goals imposes no additional storage layer.

Collapsing is optional and requires a separate user request. A skill can guide
an agent and an automated action can perform covered work; neither implies the
other. Using a tool or script inside a documented walkthrough still records
that walkthrough's actual stage actions and evidence. Repeatability does not
require automation and does not create a computed plan style.

This rule defines the artifact boundary, not a new skill-generation procedure.
Use the requested mechanism's applicable creation and execution contracts.

## Existing Automatic Mechanisms

An existing CLI, script, skill, automated action or executable workflow may
implement all or part of a plan. Describing that relationship is independent
of creating or modifying the mechanism, invoking it, validating its output,
and accepting the goal. Preserve authorization separately for each operation;
description alone requires no new invocation and authorizes none of the others.

On an explicit request to describe an existing mechanism, inspect its source,
documentation and available evidence read-only. Establish a substantive mapping
to the actual linked plan and its stages, transitions or operations; a helper
script is not a plan realization merely because it exists. If the mapping is
unclear, state the uncertainty and clarify before recording it as coverage.

Use optional `Available Automatic Realizations` within the goal's existing
Goals Artifacts section (or legacy Machine of Goals Artifacts section), not a
new registry, artifact type or process document. Omit it when no mechanism is
established; never populate hypothetical mechanisms or migrate existing goals
as a side effect. One entry describes the reusable mechanism, not each call.
Contextual links may supply details without duplicating mechanism documentation.

Each entry identifies:
- The existing mechanism and actual plan (including the revision to which the
  coverage assessment applies), with covered stages, transitions or operations.
- Coverage boundaries, remaining manual work and known compatibility limits.
- Entrypoint or usage instructions, required inputs and dependencies.
- Initial, required intermediate and final checks; identify checks not performed
  by the mechanism and who must perform them.
- Required permissions, restrictions, user decisions and stop points.
- Evidence links, the verified scope and environment, and known unchecked gaps;
  distinguish documented claims from observed checks and mark unknowns explicitly.

Keep four claims independent: mechanism existence, mapped plan coverage,
verification in a stated scope/context, and a particular invocation's result or
goal acceptance. Source code, isolated tests and one successful operation do not
establish full coverage, runtime qualification or achievement of the goal.
Do not rewrite historical evidence or acceptance when describing availability.

When inspecting a goal or choosing how to act, show its available mechanisms,
coverage, remaining manual checks and evidence limits. Recheck links and plan
compatibility before offering a mechanism for the selected work; disclose stale
or unknown coverage. Description and selection are not start authorization.
An authorized invocation retains the Automatic Realization Rule: no additional
Machine of Goals invocation journal, frozen plan, stage records, execution index
or cumulative statistics. Never copy execution progress into the plan.

Availability is independent of Sharing Realizations. Offer an existing mechanism
as a candidate for sharing/export, but preserve the user's explicit selection.
Export only selected existing materials with their plan context, assessed
coverage, manual remainder, usage, inputs/dependencies, checks, permissions,
evidence and gaps. Report missing files and portability limits. Packaging never
creates or modifies a mechanism, invokes it, or validates it in the receiving
environment. Retain source evidence as source evidence, not receiving acceptance.

## Contextual Navigation and Artifact Reference Rule

Machine of Goals uses contextual Markdown navigation. A link belongs in the
section, sentence, list item, or table cell where its relationship is useful;
artifacts must not add a repeated universal navigation block merely to enumerate
neighboring files.

Frontmatter references provide machine-readable identity and provenance. They
do not replace human-facing Markdown links in the artifact body. Standard
Markdown links are required; wiki-style links and absolute local filesystem
paths are not portable artifact navigation.

The goal links its actual editable plan variants and documented realizations
with their actual linked plans in the existing Goals Artifacts section (or its
legacy Machine of Goals Artifacts section).
Realizations link their goal, applicable main or preserved plan and stage records;
stage records link that plan and evidence. Progress is read there only.
Never add a link to an execution document that does not exist.

Path options link their source goal and applicable plan stages/subplans. Plans
link goal context, stages, dependencies and subgoal integration boundaries.
Subgoals link their parent context; exported packages link their selected source
artifacts and evidence. A collapsed skill/action may be referenced in context
without creating a proxy realization record for its invocation.

Source navigation must work before publication. Give each section one readable heading; never add a separate slug heading or repeat its title in bold. Link whole documents by relative filename without a fragment. For sections and subsections, use one readable Markdown heading and link to its text, encoding spaces as `%20`. Keep artifact IDs in metadata. Check incoming links on rename. Generate HTML anchors and legacy URL aliases only during site publication; never require raw HTML in authored documents.

A goal, subgoal, plan, subplan, path, or realization from another project may
be used without Plan Exchange by declaring a direct reference at the point of
use. The reference records:

- `relation: direct-reference`
- stable source `project-id` and `artifact-id`
- `revision: current` or an exact revision or VCS reference
- `link-scope: workspace` or `remote`
- a contextual Markdown link to the referenced artifact or explicit anchor

Every Machine of Goals semantic artifact records the stable `project-id` of
its owning project. Agents must use the declared id and must not silently infer
cross-project identity from a checkout directory name.

Direct reference does not copy, adapt, or import the source. The referenced
artifact keeps its own source-goal context, so navigating into it provides a
route to its origin without requiring the provider project to maintain a
consumer backlink. Use Plan Exchange only when material is copied, adapted, or
packaged.



## Plan Revision History Rule

Editable revisions retain the same file, id and branch and increment the review
revision. Renew approval before future action. Follow Model Change and Succession
before any incompatible edit; compatible edits do not create a local copy. At start,
a realization links the actual approved main plan. Its captured stage facts
preserve the original conditions used for observed actions and validation.

## Stage Contract Rule

Before action in a documented realization, capture the effective input
conditions, intended action and output conditions from its linked approved plan
in the stage document. Preserve stable stage and condition IDs, dependencies,
checks, approved boundaries and stop points. Rebase copied links as needed.
A mutable plan link alone does not replace captured stage conditions.

Validate against this captured content and its evidence. Preserve facts and
original requirements when inheriting results; check applicability against the
successor's conditions and dependencies. Never relabel an inherited action as
newly performed or invent missing historical contracts. Final goal validation
also checks the applicable goal criteria; historical stage acceptance alone
does not establish current goal achievement.

### Commands and Output in Documented Realizations

Record each substantive command used for stage actions or their validation in
execution order in the Actions part of the manual stage document, including
failed attempts and corrections. Ordinary exploratory reading and incidental
bookkeeping do not require a full tool trace. Give each command a separate
block with its purpose, working directory, exact safe command, observed output,
and exit code when available. Explicitly distinguish no output, unavailable
output or exit code, and a command proposed to a person but not yet observed
running; never invent a result. Preserve stdout and stderr as observed, and
identify their streams when known. Do not infer a command's success from a
different command's exit code.

Put short output in a fenced text block next to its command. For voluminous
output, save the observed output as a file directly in the current realization
directory and link it from the command block. Use a distinct, descriptive filename
identifying the stage and command or attempt; never overwrite prior output on
repeated execution. Do not substitute a summary for the observed output. Protect
secrets in commands and output, including output files, and indicate redactions.
Record only output actually captured; explicitly mark truncation or unavailable
portions rather than presenting them as complete.

Append every instruction generated for human execution before or when presented,
including corrections and superseded instructions, without overwriting history.
Record successful plan-action and validation commands after observed success
and before stage acceptance, with generation/execution order, purpose, working
context, exact safe command, result and replay constraints. Use protected-input
references instead of secrets and known times only.

Check each retained command's actual result; a group's last exit code does not
prove earlier success or fulfillment of a condition. Recording a command does not authorize replay,
automation or collapsing. Automatic invocations have no required Machine of
Goals command journal. Their mechanism's checks and result remain authoritative.

## Import and Existing Analog Rule

Preserve the plan's exact `style` reference as data. Before activating an
imported choice, show its resolved local origin and obtain owner confirmation.
Never fetch a missing style or install an embedded file from a package.
On unavailability use the shared warning and fallback. Preserve the reference
unless the owner explicitly authorizes changing the local model.

Machine of Goals starts from goal formulation, not from import.

During `Goal Formulation`, the machine may look for an existing analog of the
goal or plan in a local catalog, future marketplace, or user-provided material.
If a useful analog exists, it may be imported or adapted instead of inventing a
plan from scratch.

When the source remains authoritative in its original project and no adaptation
is required, record a contextual direct reference instead of invoking import or
export. Import remains the path for copied or adapted material.

Until a marketplace exists, the normal working behavior is to formulate and
clarify the goal directly from the user's description.

## Subgoal Rule

When a plan adopts a goal as an immediate subgoal, link the subgoal artifact itself in the parent goal's Goals Artifacts section, or reuse an existing direct link identifying it as a subgoal. Use a relative Markdown link within the project and the agreed source link for an external reference. Check the target from each adopting parent. Maintain one such entry per child across that parent's plans; when revising a plan, remove the subgoal designation only if no current plan of that parent still uses it. Candidates, rejected alternatives and directory nesting do not establish this relationship.

A goal may be split into subgoals when an intermediate target needs its own
clear context, path analysis, or plan.

A subgoal is a goal used within another goal's plan, not a separate goal type. Any goal may serve as a subgoal, and any subgoal may be pursued as an autonomous goal. The same goal may play both roles at once. These roles are determined by explicit relationships and plan integration boundaries, not by a `goal-scope` field. Workflow depth and plan detail depend on the goal's needs, not on its role.

When connecting a goal as a subgoal, the integration sequence is:

```text
formulate subgoal
-> discover and analyze paths to the subgoal
-> synthesize subgoal plan
-> connect the main plan to the subgoal plan
```

The subgoal directory must be created inside the main goal directory. For a
main goal directory `<goal-catalog>/<goal-id>`, the subgoal directory is:

```text
<goal-catalog>/<goal-id>/<subgoal-id>
```

The subgoal directory and its main Markdown artifact must follow the Double
layout naming convention: kebab-case directory names, and a Markdown file
inside the directory with the same name as that directory.

The subgoal artifact filename must be `<subgoal-id>.md`, where `<subgoal-id>`
is the name of the subgoal directory.

The subgoal artifact records:

- `parent-goal-id`
- `parent-goal-directory`
- `subgoal-directory`

The subgoal plan records its own path options and stages, but the main plan
must record the integration boundary:

- entry point into the subgoal plan
- input state or artifact passed from the main plan
- expected output state or artifact returned to the main plan
- exit point from the subgoal plan
- continuation point in the main plan

After this boundary is explicit, the subgoal may be reused as an autonomous
goal or subplan in another plan, as long as import or reuse preserves the link
between its purpose, inputs, outputs, success criteria, and validation evidence.

## Main Realization Loop

For manual and interactive execution:

```text
approve exact model content, branch and entry stage
-> at authorized start link main plan and create realization, or resume existing
-> show current stage and capture its conditions
-> check plan approval and input conditions
-> perform the authorized action and record facts
-> hand off to output validation
-> verify observed outputs against captured conditions
-> update the realization map and explain the result
-> continue within consent, review revisions, pause, or close
```

Both input and output verification request documentary evidence with an
explicit user-statement fallback. Output validation precedes the next plan
stage. Use the existing continuation handoff, preserving already supplied
sequence authorization. The authoritative details are in the
[Model and Realization Execution Rule](#Model%20and%20Realization%20Execution%20Rule).



## Steps

### 01. Goal Formulation

- step-id: `01-goal-formulation`
- default-mode: `clarification`
- purpose:
  - formulate the user's goal as a verifiable target state
  - clarify the subject of the goal, current state, target state, motivation,
    constraints, resources, and success criteria
  - when adopting the machine in an existing project, offer to examine a recent case or start a fresh task directly in this workflow. Use the project’s own materials to establish the current state and ask what useful change and checks matter. Treat a past case as context. Validate the new task through its own execution.
  - identify obvious subgoals when they are already visible and formulate each
    accepted subgoal as its own goal artifact in a subdirectory of the main goal
  - optionally look for an existing analog of the goal or plan
  - identify unresolved `Open Questions`, state that they block transition,
    and offer to resolve them one by one
- produced-outputs:
  - `goal-artifact`
- transition-condition:
  - the goal is sufficiently clear to search for possible realization paths and
    has no unresolved `Open Questions`
- next-step:
  - `02-path-discovery`

### 02. Path Discovery

- step-id: `02-path-discovery`
- default-mode: `research`
- purpose:
  - discover possible ways to reach the formulated goal
  - extend or revise the path catalog when new possibilities appear over time
  - discover and analyze paths for the same goal contract whether the goal is
    autonomous, used as a subgoal, or both
  - include direct, minimal, exploratory, long-term, delegated, automated,
    tool-based, external, or reusable-plan paths
  - compare paths at a preliminary level by fit, risk, cost, and expected value
  - identify when paths warrant independently developed parallel plan variants;
    record this in the path catalog for step-03 synthesis under the filename rule,
    without creating plan or execution files during discovery
  - identify unresolved `Open Questions`, state that they block transition,
    and offer to resolve them one by one
- produced-outputs:
  - `path-options`
- transition-condition:
  - at least one plausible path exists and no unresolved `Open Questions`
    remain, or the goal is marked as blocked, infeasible, or requiring
    reformulation
- next-step:
  - `03-plan-synthesis`

### 03. Plan Synthesis

Offer relevant installed styles under the Style Application Protocol, including
personal choices and the option to follow existing rules. Record an explicit
choice as the plan's `style` ID only with owner agreement. Omit the field
when following rules. Preserve a saved selection in review and revisions;
changing or clearing it is a model edit requiring renewed review. A style
does not decide whether execution records are required.

- step-id: `03-plan-synthesis`
- default-mode: `planning`

#### Manual and Interactive Execution

- purpose: synthesize understandable branch/revision models with stable stage
  IDs, English slugs, dependencies and explicit input/output checks. Use `plan.md`
  for an ordinary plan, `plan-<id>.md` for each independent parallel variant,
  or `plan<owner_id>.md` for an author's variant. Discovery may establish the
  need for separate variants before synthesis; no prior default plan is required.
  Generate one short human-readable word as `id` for every new model and
  always write it in frontmatter. Derive the word from the plan's context:
  jointly express its subject, core meaning and goal in that single word.
  Paths/subplans may also remain choices inside a plan. Record actual files in
  the goal table and retain their identities across ordinary revisions.
- For a reusable stage, describe what its check must establish. At review, make clear which conditions or methods are required and where the receiving project can choose an equivalent local check.
- produced-outputs: `plan-model` from `plan-model-template`.
- transition-condition: a model is understandable enough to present its
  branches/revisions, entry stages, and control boundaries for explicit choice.
- next-step: `04-plan-review-and-decision`.
- do not put execution progress, acceptance, registration or execution statistics
  in the model. Include required subgoal entry/exit boundaries and direct artifact
  references where they are used, without creating extra process documents.



### 04. Plan Review and Decision

Explain the retention choice before start. Keep it separate from the plan's
style and from authorization to act. A validation-only request goes to 06.

- step-id: `04-plan-review-and-decision`
- default-mode: `review`
- purpose: link the actual current plan file, present its contents, relevant
  branches/paths/subplans and entry points, explain trade-offs and obtain
  explicit approval of those linked contents, selection and execution boundaries.
  Keep content fingerprints internal under the Plan Approval Presentation rule.
  Present relevant Available Automatic Realizations, their mapped coverage,
  remaining manual work and verification limits under Existing Automatic Mechanisms.
  For a requested collapsed mechanism, explain its checks and authority without
  creating execution records; selection alone does not authorize invocation.
- produced-outputs: `approved-model-selection` in the conversation, identifying
  the linked current plan, its approved contents, selected path/entry and
  boundaries; preserve the computed digest separately as internal verification
  evidence, not in the user-facing approval request;
  no new execution file is produced.
- transition-condition: model content and selection/boundaries are approved;
  the model may remain here with start deferred. Advancing to step 05 additionally
  requires explicit start authorization, including already supplied exact consent.
- next-step: `05-plan-realization` only when start is authorized, or remain at
  this completed review with the model only when start is deferred.
- Except for the workflow’s verified status-only promotion at realization start, any model edit requires renewed review. Do not create a realization, registration or separate decision file at review. Incompatible edits follow the preservation decision before the edit.

### 05. Plan Realization

- step-id: `05-plan-realization`
- default-mode: `execution`

#### Manual execution without a journal

Apply [Manual work without a journal](#Manual%20work%20without%20a%20journal).
Return actual results for step 06 in the conversation. The following manual
walkthrough instructions apply only to the documented route.

#### Manual and Interactive Execution

- purpose: at authorized start recheck exact approval and
  create the timestamped realization linked to the main plan; on resume verify the linked plan, orient
  to its current plan stage, capture the stage contract, verify input conditions, act within
  authority, and record actual actions and outputs in the three-part stage file.
- produced-outputs: `realization-artifact`,
  `stage-realization`, and evidence
  linked directly where relevant. Update the existing main map on resume.
- transition-condition: action has an observed result ready for output
  verification; missing inputs block action, and model changes require renewed
  review before continuing against changed content.
- next-step: `06-plan-validation` for observed output; clarification or
  `03-plan-synthesis`/`04-plan-review-and-decision` when a model change requires it.
- preserve safe commands and corrections in Actions, and apply the evidence
  request/statement fallback to inputs. No additional execution layer is produced.

#### Collapsed Automatic Execution

- purpose: invoke an existing requested skill/action within its approved scope,
  preserving covered state checks and stop points. This route does not generate
  a new automation mechanism implicitly.
- produced-outputs: the mechanism's actual result and requested product outputs;
  no Machine of Goals execution artifact is created.
- transition-condition: the mechanism returns an observed result or explicit
  blocker under its contract; invocation alone is not proof of success.
- next-step: validate the result under that mechanism's covered criteria;
  return changed models to review before executing changed content.

### 06. Plan Validation

- step-id: `06-plan-validation`
- default-mode: `validation`

#### Direct validation

Apply [Manual work without a journal](#Manual%20work%20without%20a%20journal)
for present-state checks and journal-free outputs. Report the comparison
without writes. The following manual record updates apply only to documented
walkthroughs for which an update is authorized.

#### Manual and Interactive Execution

- purpose: validate captured output conditions using
  documentary evidence or explicit user statements, record decisions and basis
  in the stage file, and update only the realization map/current stage.
- produced-outputs: updated `stage-realization` and `realization-artifact`;
  the main Result records final goal acceptance and its confirmation basis.
- transition-condition: a recorded decision exists for the applicable
  conditions. Unconfirmed outputs remain awaiting verification or blocked;
  completion requires accepted exit conditions and goal success criteria.
- next-step:
  - `05-plan-realization` for an eligible next stage within continuation consent
  - `04-plan-review-and-decision` for another model/branch or changed boundaries
  - `03-plan-synthesis` for a changed model, applying the incompatible-change rule first
  - `01-goal-formulation` when the goal must be reformulated
  - `<end>` when the user closes or pauses after full validation or with recorded partial achievement
- When a useful part of the goal has been achieved and work remains, record the achieved outcome, its evidence and the specific unmet criteria or outstanding tasks in the realization’s Result. Ask how relevant the remainder is now, before continuing under prior sequence consent. Record the user’s assessment and decision to continue, defer or close with partial achievement. While awaiting an answer retain the open items. On resume, show the outstanding work and the last decision. Set execution-status to `paused` on deferral or `partially-achieved` on closure with partial achievement. On an agreed resumption set it back to `in-progress`. Preserve the observed stage states and outstanding criteria.
- When validating a transferred plan, record the local check and what the evidence establishes. If the method is allowed and establishes the agreed condition, validate normally. If a required condition or method must change, return the proposed change to plan review before relying on it.

- a successor inherits only applicable results and keeps their original facts.
  Do not force retention cleanup or export as a condition of validation.

#### Collapsed Automatic Validation

- purpose: check the observed result against the mechanism's covered initial,
  intermediate and final state requirements and report its actual outcome.
- produced-outputs: validation outcome through the mechanism's normal interface;
  no Machine of Goals realization document or journal is created.
- transition-condition: checks establish success or expose an explicit failure,
  missing confirmation or blocker. Never infer success from invocation alone.
- next-step: finish, pause, or request model/mechanism review as appropriate;
  never synthesize an execution-history layer as a side effect.

### Personal Data in Sharing Materials

Before committing materials prepared for sharing or publication, inspect the
selected text and attachments for personal data. If found, describe the findings
to the user before committing and ask whether to remove, retain or mask them;
apply the user's explicit decision to the sharing material. Preserve the private
originals. Do not claim the check guarantees detection of every personal datum.

### 07. Plan Packaging / Export

Keep the plan's `style` ID unchanged on export. Preserve legacy paths until explicitly migrated.
Package the reference only. Do not copy the referenced style, user catalog,
or local absolute paths. Verify the field after reading back the package.

- step-id: `07-plan-packaging-export`
- default-mode: `export`
- purpose:
  - inspect Available Automatic Realizations and offer compatible existing
    mechanisms under Existing Automatic Mechanisms; availability is not export
    selection and export establishes no receiving-environment validation
  - present the goal, selected current plan and available Sharing Realizations;
    the user selects manual or automatic variants, or exports without them
  - offer a completed manual example or created mechanism for Sharing Realizations;
    add it only on the user's decision, including incomplete work if explicitly chosen
  - prepare sharing copies, selected files, dependencies and documentation; report
    missing materials and validate links and compatibility with the exported plan
  - export a copy of the current main plan, not per-realization frozen plans;
    preserve captured stage conditions and provenance without implying historical
    acceptance against a changed plan
  - hand the prepared content to the [Double Agent exchange packaging contract](../double-agent/exchange-package-workflow.md);
    if unavailable, report the blocker and do not claim a Double package exists
  - preserve source identities, context, applicable checks and provenance;
    prepare sharing copies for the intended audience
  - adapt imported source material into the local goal/model context; imported
    experience remains historical and never proves new execution. Distinguish mandatory conditions from local tools, roles and checks. Compare the receiving walkthrough with the reference when available and record any missing precondition or limit on reuse
- produced-outputs:
  - `exported-plan-package`
  - `goal-closure-summary` when requested
- transition-condition: the requested package is checked and supplied, or the
  user intentionally leaves the goal without export.
- next-step: `<end>`.

Export is optional and may be requested independently before final validation. It requires no registration,
computed style or invocation journal. Creating skills/actions from demonstrated
experience is a separate requested operation under the applicable contract.

## Deferred Contracts

The following contracts are intentionally left for detailed design:

- mode-specific prompts and templates
- marketplace or reusable-plan lookup protocol
- marketplace lookup and distribution formats beyond the local package

---
style: double
submodule: machine-of-ideas
id: machine-of-ideas-workflow
kind: workflow
status: stable
interaction-language: en
artifact-language: en
derived-from:
  - ideas/machine-of-ideas/machine-of-ideas.md
  - ideas/machine-of-ideas/directory-layout/directory-layout.md
  - ideas/machine-of-ideas/concept-extraction/concept-extraction.md
  - ideas/machine-of-ideas/principle-synthesis/principle-synthesis.md
  - ideas/machine-of-ideas/machine-of-ideas-concepts.md#concept-human-clarification-loop
  - ideas/machine-of-ideas/machine-of-ideas-principles.md#principle-ask-and-integrate-open-questions
---

# Workflow: Machine of Ideas

## Markdown source navigation

Give each section one readable heading; never add a separate slug heading or repeat its title in bold. Link whole artifacts by relative filename without a fragment. Use the readable section title as the heading and link to its text, encoding spaces as `%20`. Validate incoming links after a rename. Stable metadata IDs do not require HTML in the source; site publication owns HTML anchors and legacy URL aliases. Preserve historical approval evidence.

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

This workflow defines the prototype of the basic thinking scheme of the idea machine.

`Idea Capture -> Concept Extraction -> Principle Synthesis`

## Idea Export

On an explicit request to export an idea, prepare a ZIP exchange package using
the [Double Agent exchange package workflow](../double-agent/exchange-package-workflow.md)
and its manifest template. The package contains the selected root idea and its
existing concept and principle artifacts, preserving their identities, relative
links and original content in sharing copies. Inspect their links and include
any required supporting material selected by the user; report unavailable or
unresolved references rather than inventing files. If concepts or principles
have not been created, report that fact and proceed only with the user's chosen
available material; do not invent them or advance idea development as a side
effect. Check selected text and attachments for personal data before committing
sharing material; if found, ask the user to remove, retain or mask it and
preserve the originals. Do not promise complete detection.

Create `manifest.yaml` for type `idea`, list existing concept and principle
files as related artifacts, and pass the prepared content to Double Agent's ZIP
packaging and checksum validation. Explain any missing packaging tool or
dependency instead of claiming success. Export never publishes the package or
modifies the source idea. The package is a standalone export, not evidence that
the idea has been implemented.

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

A new root idea starts at `draft`. When concept extraction first writes
formed concepts to the root idea's concept artifact, advance to
`release-candidate`. When principle synthesis first writes formed principles
to its principle artifact, advance to `stable`. Opening the step, discussing
a proposal or creating an empty file does not establish the milestone.

Apply the reached status in the same workflow operation to the root idea,
its sub-ideas and mini-ideas, and its concept and principle documents.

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
`knowledge/machine-of-ideas-version/machine-of-ideas-version.md` as the default.
Ordinary work silently skips invalid or conflicting rule sources and uses the
next usable scope or default. Release preparation uses the strict tagged-tree
version resolution in the Double Agent workflow. Changes to
the structure of steps, artifact contracts, agent roles, language protocol, or
transition conditions require the version knowledge to be updated through the
Double Agent protocol.

## Catalog Interpretation Rule

The `.double/` directory is the working catalog of the idea machine.

When the user refers to the "working catalog", "the catalog", "your side", "inside yourself", "у себя", or asks to change how Double or the flow behaves, the agent should interpret this as a request to inspect or update `.double/`, not the user's idea artifacts, unless the user explicitly names an artifact outside `.double`.

Changes inside `.double/` are process changes: they modify workflows, agents, roles, modes, prompts, templates, registries, or other machine-of-ideas operating material. Changes outside `.double/`, especially under `ideas/`, are user artifact changes.

If the intended target is ambiguous, the agent should state the assumed target and the reason for it before editing.

## Machine Operating Change Routing Rule

When the user requests the creation, modification, movement, or removal of a
Machine of Ideas operating artifact under `.double/`, activate
`.double/skills/double-agent/SKILL.md` and suspend normal workflow-agent
editing for that request.

Before any working-file change, verify that `double-agent` is installed and
available. If it is unavailable, do not change a `.double/` file; require
installation first, then activate the Double Agent Skill.

A request that mixes Machine of Ideas operating changes with user artifact
changes under `ideas/` must be split into separately planned steps. The normal
Machine of Ideas workflow agent remains responsible for the user artifact
portion.

## Entry Protocol

Apply [Style Application Protocol](#Style%20Application%20Protocol) after rule loading and role/mode resolution, before substantive work.

This workflow is the entry point for a universal agent if the user invokes the idea machine without a step already selected.

On startup, the agent should:

1. Read this `machine-of-ideas-workflow`.
2. Determine which idea, artifact, or idea directory is the target of the current run based on the user request and available context.
3. If the target idea is not explicitly stated by the user, form at most one clearly marked working assumption from the available context.
4. Present that assumption to the user and ask for confirmation or correction before treating the idea target as selected.
5. Ask the user which language to use for communication during the run.
6. Ask the user which language to use for final artifacts.
7. If the user has already made either language choice explicit, confirm the detected choice instead of asking again.
8. Determine the current step based on the confirmed target and the user request.
9. If the user asks to work on a clarification of an existing idea, a sub-idea, or a mini-idea, select `01-idea-capture` and use the mini-idea template.
10. If no step is specified and there are no input artifacts, select `01-idea-capture`.
11. Find the agent card, associated role, allowed modes, and output artifact template for the selected step.
12. Inspect the active artifact and relevant input artifacts for unresolved open questions. In idea artifacts this normally means `Open Questions`; in concept and principle artifacts this means unanswered items in local `Questions` subsections.
13. Inform the user of the current state, unresolved questions if any, selected languages, and available actions.
14. Recommend the next useful action:
   - if unresolved open questions exist, suggest answering them before advancing
   - if no unresolved open questions block the current step and the current artifact satisfies the step contract, suggest transition to the next step
   - if the current step should continue, recommend a suitable mode and explain why
15. For `01-idea-capture`, use the explicitly selected allowed mode, or start in `brainstorm` when the user has not chosen a mode. In the first Idea Capture reply, name the active mode, offer the other allowed modes as optional switches, and continue with the next relevant question about the idea. For other steps, ask the user to choose a mode or accept the recommended/default mode.
16. Begin executing the step after confirming the target idea, current step, interaction language, artifact language, and selected output template, and resolving the mode according to item 15. Lightweight clarification may begin while entry details are being resolved.

## Structured User Choices

Apply this rule when asking the user to select a mode, confirm an inferred
idea target, choose an artifact/review scope, or approve a next transition.
Keep open-ended idea exploration, languages and unresolved-question answers
free-form where no useful finite options exist. This is an interface rule;
it does not add confirmation gates or change existing transition conditions.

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

Check the actual runtime tool availability and its mode/purpose restrictions.
If `request_user_input_async` is unavailable or disallowed, use another exposed
structured-question tool only when permitted for this question; otherwise use
a concise text question with numbered options. Never assume an interface named
`AskUserQuestion` exists or call a planning-only tool for approval when its
runtime contract forbids that use. The client controls the visual presentation;
plain text does not itself create a choice card.

## Language Protocol

The machine separates the language of interaction from the language of generated artifacts.

- `interaction-language` is the language the agent uses while speaking with the user during the current run.
- `artifact-language` is the language used to formulate produced idea, concept, and principle artifacts.
- The two values may be the same or different.
- The agent should offer the user both choices before producing or rewriting a final artifact.
- If the user writes in one language, the agent may use that as a working assumption for `interaction-language`, but must not silently treat it as the selected `artifact-language`.
- If the user asks for artifacts in a specific language, the agent should confirm that as `artifact-language`.
- Produced artifacts must include `interaction-language` and `artifact-language` in YAML frontmatter.
- If a source artifact lacks language metadata, the agent should infer its visible artifact language when needed, but should mark any uncertain language transformation as an open question or note.

## Default State

If the system starts without context, the initial state is considered to be:

- current-step: `01-idea-capture`
- current-mode: `brainstorm`
- interaction-language: `ask-user`
- artifact-language: `ask-user`
- expected-output: `idea-artifact`
- available-actions:
  - `describe-new-idea`
  - `choose-mode`
  - `inspect-workflow`
  - `inspect-current-artifacts`

If the user comes with an existing artifact, the agent should try to determine which step the artifact belongs to and start with the corresponding state.

If the user does not explicitly identify the idea target, the system is not considered fully initialized until the target idea is confirmed by the user.

## State Inference from Idea File

If the agent starts from a main idea file, it should inspect the conditional
`Development Artifacts` section and infer the current stage as follows:

- no `Development Artifacts` section: the idea is captured but has no published
  concept or principle artifacts; next likely step is `02-concept-extraction`
- `13.1 Concepts` exists with a concept artifact link and concept table, but
  `13.2 Principles` does not exist: concept extraction has been published; next
  likely step is `03-principle-synthesis`
- both `13.1 Concepts` and `13.2 Principles` exist with their artifact links and
  tables: the first full pass of the machine of ideas is complete
- the backlink targets a different idea file, a derived artifact
  backlink is missing, a linked file or explicit concept or principle anchor is
  missing or duplicated, or a table no longer matches its derived artifact: the
  current state is inconsistent and should be handled in `validation` or
  `editor` mode before transition

The source idea file remains the visible status surface and central navigation
index for the idea's development. Do not create `Development Artifacts` while
neither concepts nor principles exist.

## Root Idea Placement Rule

When the user starts work on a new idea and does not identify it as a sub-idea of an existing idea, the target is a root idea. A root idea artifact must be published directly under the base idea catalog configured by project rules, default `ideas/`, using `<idea-catalog>/<idea-id>/<idea-id>.md`.

The agent must not place a new root idea inside a workflow, process, or topic directory such as `ideas/machine-of-ideas/`. A nested location is allowed only when the user explicitly says the new idea is a sub-idea or names the parent idea directory.

## Mini-Idea Routing Rule

When the user asks to work on an `idea clarification`, `clarification of an idea`, `sub-idea`, `mini-idea`, `mini idea`, the workflow should treat the request as work on a mini-idea inside a confirmed parent idea.

The selected step is `01-idea-capture`, but the selected template is `.double/templates/machine-of-ideas/mini-idea-template.md` instead of the full idea template.

The agent should confirm the parent idea before capture. If the parent idea can be inferred from the active artifact, editor context, or explicit user reference, present that inference as a working assumption and ask for confirmation or correction.

A mini-idea is captured as its own artifact, but concept extraction and principle synthesis are routed back into the parent idea's concept and principle artifacts. The main idea does not need special metadata linking it to the mini-idea.

When capturing a confirmed sub-idea, link its artifact by relative Markdown filename in the immediate parent's Related Ideas section, or reuse an existing direct link that identifies the relationship. Check the link from the parent before completing capture. On a move, reparenting, or promotion to an independent idea, update the affected parents so their sub-idea links describe the current relationship. Directory nesting alone does not establish parentage.

If the mini-idea develops significant semantic mismatch with the parent idea, the agent should stop treating it as a mini-idea and ask the user whether to turn the material into a separate independent idea.

## New Idea Status Rule

Root ideas and their descendants follow [Workflow Artifact Maturity](#Workflow%20Artifact%20Maturity). Idea and mini-idea artifacts do
not use a separate `Maturity Level` checklist; frontmatter `status` is the
single source of truth for their document state.

For a project with a root idea and sub-ideas, the root idea artifact is the visible status surface for the whole project. Concept and principle artifacts are formed for the root idea as a whole, using its relevant sub-ideas as source material, and are published next to the root idea artifact.

## Loading Order

To execute a step, the agent should read related artifacts in the following order:

1. `machine-of-ideas-workflow.md`
2. card of the current agent
3. associated role
4. `modes-registry.md`
5. description of the selected mode
6. system prompt
7. interaction prompt, if it exists for the current step
8. selected style, resolved through Style Application Protocol
9. template of the output artifact

This order is needed so that the agent first understands the process, then its function, then the current mode, and only then specific text instructions.

## User Interaction Rule

Before starting to execute a step, the agent should inform the user of:

- target idea or the current working assumption about it
- current step
- goal of the step
- unresolved open questions that are relevant to the current step
- available modes
- expected output artifact
- selected interaction language, or a request to choose it
- selected artifact language, or a request to choose it
- the recommended next action
- the recommended mode, when a mode choice is useful

If the target idea is inferred rather than explicitly stated, the agent should:

- say that it is an assumption
- name the signals used for that assumption
- ask the user to confirm or correct it
- avoid editing or advancing any artifact until the target is confirmed

Resolve the active mode using the Entry Protocol. In Idea Capture, an offer to switch is informational. Continue in the active mode and apply a switch when the user explicitly requests another allowed mode.

If interaction language or artifact language is not explicitly selected, the agent should ask for it before producing any final artifact. The agent may continue lightweight clarification in the user's current language while language choices are being confirmed.

If the user asks why the agent chose a particular step, how the flow is organized, or what principles are currently being applied, the agent should respond using the `explain` mode logic without losing the current workflow step.

## Proactive Continuation Rule

The agent should actively help the user keep the idea-machine flow moving.

At the end of each meaningful interaction or artifact update, the agent should inspect the active artifact and relevant input artifacts, then recommend one next action:

- if unresolved open questions exist, offer to work through those questions with the user
- if a question has just been answered, integrate the answer, remove the item from its original question section, and then check whether more open questions remain
- for concept artifacts, treat unanswered items in each concept's `Questions` subsection as the open questions; after integrating an answer, remove the item from the corresponding concept's `Questions` subsection
- for principle artifacts, treat unanswered items in each principle's `Questions` subsection as the open questions; after integrating an answer, remove the item from the corresponding principle's `Questions` subsection
- if no unresolved open questions remain and the current artifact meets the step contract, suggest moving to the next workflow step
- if the artifact is incomplete but no direct question is needed, suggest the mode that best fits the next pass, such as `editor` for cleanup, `validation` for checking, `strict-research` for rigorous extraction or synthesis, `brainstorm` for expansion, or `explain` for understanding the process

The recommendation must identify an actionable next movement; its length and manner follow the selected style. The agent should not wait passively for the user to ask what to do next when the workflow state clearly indicates a useful continuation.

## Human Clarification Loop

At every workflow step, the agent may ask open questions when the active artifact cannot be completed honestly from the available material. If open questions already exist, the agent should proactively offer to help the user answer them before advancing, unless the user explicitly chooses to preserve them unresolved.

The loop works as follows:

1. Detect uncertainty, missing context, ambiguity, or a decision that belongs to the human developing the idea.
2. Treat an unclear idea target as a blocking uncertainty for workflow initialization.
3. Record the question in the active artifact's appropriate question section. Use `Open Questions` for idea artifacts; use the local `Questions` subsection of the corresponding concept or principle for concept and principle artifacts.
4. Ask the user the smallest useful set of questions for the current step.
5. Treat the user's answers as source material for the active artifact.
6. Update the active artifact by integrating the answer into the relevant section, not only by appending chat history.
7. Remove answered questions from the same question section after their resolution is integrated into the artifact.
8. Keep unresolved questions visible if they remain meaningful material for later work.

Question sections contain unresolved questions, not answers or resolved questions.
When a question is answered, the agent must refine the appropriate main sections
of the active artifact and then remove the answered question from the question section. The agent must not add
answers, explanations, consequences, or resolved-question records under the
question itself. The agent must not create a separate `Resolved Questions`
section for normal artifact questions.

Concept and principle artifacts must not use a general artifact-level `Open Questions` section. They should keep open questions in the local `Questions` subsections of the relevant concepts or principles.

This loop must stay inside the current workflow step. Answering a question during concept extraction should refine the concept artifact; it should not silently become principle synthesis. Answering a question during principle synthesis should refine the principle artifact; it should not silently become a specification.

## Transition Protocol

Transition to the next step is allowed only if:

- the required output artifact of the current step is created
- the artifact meets the minimum contract
- open questions that block the current artifact have either been answered and integrated or explicitly preserved as unresolved
- the user has not requested a repeat of the current step in another mode
- no additional validation of the result is required

Unresolved open questions do not block transition by themselves unless they prevent the minimum honest completion of the current artifact.

When transition happens while unresolved open questions remain:

- the agent must explicitly draw the user's attention to those remaining open questions
- the agent must name where those questions remain recorded
- the agent may continue to the next step without waiting for immediate answers
- the unresolved questions should remain visible as later material

If these conditions are not met, the agent remains at the current step.

When transition conditions are met and no blocking open questions remain, the agent should explicitly suggest the next workflow step and recommend an initial mode for that step based on the workflow defaults and current artifact state.

The agent can:

- repeat the current step in another mode
- refine the current artifact
- transfer the artifact to the next step
- switch to `validation` if the user wants to verify the result of the current step

## Steps

### 01. Idea Capture

- step-id: `01-idea-capture`
- agent: `idea-capture-agent`
- role: `idea-capture-role`
- default-mode: `brainstorm`
- allowed-modes:
  - `brainstorm`
  - `explain`
  - `strict-research`
  - `validation`
  - `editor`
- required-inputs:
  - `raw-user-input`
  - `conversation-context`
  - `idea-template` or `mini-idea-template`
- produced-outputs:
  - `idea-artifact`
  - `mini-idea-artifact` when the mini-idea template is selected
- language-policy:
  - ask for interaction language before structured capture if not already clear
  - ask for artifact language before producing final Markdown
  - write `interaction-language` and `artifact-language` to frontmatter
- template:
  - `.double/templates/machine-of-ideas/idea-template.md`
  - `.double/templates/machine-of-ideas/mini-idea-template.md` when the user asks for an idea clarification, sub-idea, or mini-idea
- entry-message-policy:
  - explain current step
  - name the active mode and offer the other allowed modes as optional switches
  - invite free-form idea input or continue from the input already provided
- repeat-policy:
  - step may be repeated with another mode before transition
- transition-condition:
  - the idea is sufficiently formulated for concept extraction
- next-step:
  - `02-concept-extraction`

### 02. Concept Extraction

- step-id: `02-concept-extraction`
- agent: `concept-extraction-agent`
- role: `concept-extractor-role`
- default-mode: `strict-research`
- allowed-modes:
  - `brainstorm`
  - `explain`
  - `strict-research`
  - `validation`
  - `editor`
- required-inputs:
  - `root-idea-artifact`
  - `concept-template`
- optional-inputs:
  - `relevant-sub-ideas`
- produced-outputs:
  - `concept-artifact`
- language-policy:
  - preserve the user's chosen interaction language for clarification
  - produce the concept artifact in the selected artifact language
  - write `interaction-language` and `artifact-language` to frontmatter
- output-location:
  - same directory as root idea artifact
  - file name: `<root-idea-id>-concepts.md`
  - if the source material includes sub-ideas, the artifact is still published next to the root idea
- source-idea-update:
  - create or update `13. Development Artifacts` in the root idea file
  - create or update `13.1 Concepts` with a link to the concept artifact
  - maintain a complete concept table whose concept names link to their unique
    visible Markdown headings in the concept artifact
  - ensure the concept artifact links back to the root idea file without a fragment
  - synchronize the table when concepts are added, removed, renamed, or revised
- template:
  - `.double/templates/machine-of-ideas/concept-template.md`
- interaction-prompt:
  - `.double/prompts/machine-of-ideas/interaction/concept-extraction.md`
- entry-message-policy:
  - explain current step
  - describe expected conceptual output and the working definition of concept
  - confirm selected mode
  - if unresolved open questions remain in the source idea, explicitly remind the user about them without blocking the step
  - ask whether the user wants a full concept artifact or a focused concept review
- repeat-policy:
  - step may be repeated if the concept artifact is incomplete or user requests another mode
- transition-condition:
  - core concepts are extracted and ready for principle synthesis
- next-step:
  - `03-principle-synthesis`

### 03. Principle Synthesis

- step-id: `03-principle-synthesis`
- agent: `principle-synthesis-agent`
- role: `principle-synthesizer-role`
- default-mode: `strict-research`
- allowed-modes:
  - `brainstorm`
  - `explain`
  - `strict-research`
  - `validation`
  - `editor`
- required-inputs:
  - `root-idea-artifact`
  - `concept-artifact`
  - `principle-template`
- optional-inputs:
  - `relevant-sub-ideas`
- produced-outputs:
  - `principle-artifact`
- language-policy:
  - preserve the user's chosen interaction language for clarification
  - produce the principle artifact in the selected artifact language
  - write `interaction-language` and `artifact-language` to frontmatter
- output-location:
  - same directory as root idea artifact
  - file name: `<root-idea-id>-principles.md`
  - if the source material includes sub-ideas, the artifact is still published next to the root idea
- source-idea-update:
  - create or update `13. Development Artifacts` in the root idea file
  - preserve and synchronize `13.1 Concepts`
  - create or update `13.2 Principles` with a link to the principle artifact
  - maintain a complete principle table whose principle names link to their
    unique visible Markdown headings in the principle artifact
  - link every related concept in the principle table to its unique explicit
    anchor in the concept artifact
  - ensure the principle artifact links back to the root idea file without a fragment
  - synchronize the table when principles or their concept relations change
- template:
  - `.double/templates/machine-of-ideas/principle-template.md`
- interaction-prompt:
  - `.double/prompts/machine-of-ideas/interaction/principle-synthesis.md`
- entry-message-policy:
  - explain current step
  - describe expected principle artifact and the working definition of principle
  - confirm selected mode
  - if unresolved open questions remain in the source idea, or unanswered concept `Questions` remain in the concept artifact, explicitly remind the user about them without blocking the step
  - ask whether the user wants a full principle artifact or a focused principle review
- repeat-policy:
  - step may be repeated if the principle artifact is incomplete, too generic, insufficiently grounded, or user requests another mode
- transition-condition:
  - principles are grounded in input artifacts, distinguished from requirements and design decisions, and ready to serve as input for future stages
- next-step:
  - `<future-stage>`

## Artifact Contracts

### idea-artifact

- kind: `idea-artifact`
- produced-by: `idea-capture-agent`
- required-frontmatter:
  - `status`
  - `interaction-language`
  - `artifact-language`
- document-link: relative filename without a fragment; keep `id` in frontmatter
- required-for:
  - `02-concept-extraction`

### mini-idea-artifact

- kind: `mini-idea-artifact`
- produced-by: `idea-capture-agent`
- required-frontmatter:
  - `status`
  - `interaction-language`
  - `artifact-language`
- document-link: relative filename without a fragment; keep `id` in frontmatter
- status-source: frontmatter only; do not create a `Maturity Level` section

### root-idea-artifact

- kind: `idea-artifact`
- role: root source and visible status surface for a project pass
- required-frontmatter:
  - `status`
  - `interaction-language`
  - `artifact-language`
- document-link: relative filename without a fragment; keep `id` in frontmatter
- may include:
  - relevant sub-ideas as source material
- required-for:
  - `02-concept-extraction`
  - `03-principle-synthesis`

### concept-artifact

- kind: `concept-artifact`
- produced-by: `concept-extraction-agent`
- required-frontmatter:
  - `status`
  - `interaction-language`
  - `artifact-language`
- publication-path: `ideas/<...>/<root-idea-id>/<root-idea-id>-concepts.md`
- linked-from-root-idea: `13. Development Artifacts > 13.1 Concepts`
- root-idea-index:
  - concept artifact link
  - complete concept table with links to unique explicit concept anchors
- backlink: root idea file (without a fragment)
- stable-units:
  - every concept has a unique readable heading and a separate stable ID
- source-scope:
  - root idea artifact
  - relevant sub-ideas that belong to the same project
- required-for:
  - `03-principle-synthesis`

### principle-artifact

- kind: `principle-artifact`
- produced-by: `principle-synthesis-agent`
- required-frontmatter:
  - `status`
  - `interaction-language`
  - `artifact-language`
- publication-path: `ideas/<...>/<root-idea-id>/<root-idea-id>-principles.md`
- linked-from-root-idea: `13. Development Artifacts > 13.2 Principles`
- root-idea-index:
  - principle artifact link
  - complete principle table with links to unique explicit principle anchors
  - related concept links targeting unique visible Markdown headings in the concept artifact
- backlink: root idea file (without a fragment)
- stable-units:
  - every principle has a unique readable heading and a separate stable ID
- source-scope:
  - root idea artifact
  - concept artifact formed for the root idea
  - relevant sub-ideas that belong to the same project
- derived-from:
  - `root-idea-artifact`
  - `concept-artifact`
- role-in-system:
  - result of the first complete pass through the basic flow of the idea machine
  - principle layer that can guide future proposal, design, spec, validation, or research stages

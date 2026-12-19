---
style: double
submodule: machine-of-knowledge
id: machine-of-knowledge-workflow
kind: workflow
status: stable
interaction-language: en
artifact-language: en
derived-from:
  - ideas/machine-of-knowledge/machine-of-knowledge.md
  - ideas/machine-of-knowledge/machine-of-knowledge-concepts.md
  - ideas/machine-of-knowledge/machine-of-knowledge-principles.md
  - .double/workflows/machine-of-ideas/machine-of-ideas-workflow.md
---

# Workflow: Machine of Knowledge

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

This workflow extracts a piece of knowledge and preserves it as a knowledge
artifact. It is intentionally a one-step machine:

`Knowledge Extraction -> Knowledge Artifact`

## Inherited Common Contract

Machine of Knowledge reuses these common concepts from Machine of Ideas:

- confirm the target before writing an artifact
- choose interaction language and artifact language separately
- use user-selectable modes without changing the workflow step
- ground the artifact in supplied source material
- preserve unresolved questions in the active artifact
- integrate answers into the artifact instead of leaving them only in chat
- use validation before declaring an uncertain artifact complete
- keep machine operating material under `.double/`

This workflow is the canonical source for knowledge-specific behavior.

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

Create each new artifact with `status: draft` in Markdown frontmatter or
top-level YAML metadata. Show that literal field inside each new artifact
template. Advance document maturity one step at a time through
`draft` → `release-candidate` → `stable` after the applicable review.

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
`knowledge/machine-of-knowledge-version/machine-of-knowledge-version.md` as the default.
Ordinary work silently skips invalid or conflicting rule sources and uses the
next usable scope or default. Release preparation uses the strict tagged-tree
version resolution in the Double Agent workflow.
Changes to the workflow, artifact contract, agent role, or transition
conditions require the version knowledge to be updated through the Double Agent
Skill.

## Operating Artifact Maintenance

When a request creates, changes, moves, or removes a Machine of Knowledge
operating artifact under `.double/`, activate
`.double/skills/double-agent/SKILL.md`.

Before any working-file change, verify that `double-agent` is installed and
available. If it is unavailable, do not change a `.double/` file; require
installation first, then activate the Double Agent Skill.

Machine of Knowledge remains responsible for knowledge artifacts in the selected knowledge catalog and `.double-rules/`; they are not Machine of Knowledge operating artifacts.

## Knowledge Catalog Rule

- The ordinary knowledge catalog defaults to `./knowledge` in the active user
  project; use the base catalog configured by applicable project rules.
- The catalog follows the [Double layout naming convention](../../../Double.md#Double%20layout%20naming%20convention).
- The catalog note is `<knowledge-catalog>/<catalog-name>.md`.
- Resolve an applicable storage schema before choosing the artifact path.
- Without a storage schema, ordinary items default to
  `<knowledge-catalog>/<knowledge-id>/<knowledge-id>.md`. Project or group
  items default to `<selected-level>/.double-rules/<knowledge-id>/<knowledge-id>.md`.
- Accepted scoped knowledge is linked from the selected level's
  `.double-rules/double-rules.md` regardless of its selected internal layout.
- Ids and filenames use `kebab-case`. The default layout uses matching directory
  and filename stems; a storage schema may group distinct artifact files in one
  subject directory while preserving each artifact's id and document identity.
- Machine operating material remains under `.double/`; it must not be published as knowledge merely because it supports extraction.

If the selected ordinary knowledge catalog does not yet exist, the first knowledge run may create the
catalog and its `knowledge.md` note before publishing the first item.

## Knowledge Identity and Semantic Overlap

Within knowledge extraction, review, or an authorized refactoring, inspect the
relevant available knowledge in the affected catalogs and scopes for possible
overlap before creating or reconciling an item. Compare the subject, scope,
meaning, and applicable values; do not infer equivalence from similar wording
alone. A matching `id` is a candidate for the same knowledge, not proof that
independently created artifacts have the same meaning. Report a same-id
collision with different meanings and resolve it with the user before dependent
work; do not silently overwrite or apply precedence to unrelated knowledge.

When different ids may describe the same knowledge, present the evidence and
differences to the user. Ask whether the meanings and scopes actually overlap;
do not silently merge them. After confirmation and authorization of the concrete
refactoring, agree on one canonical knowledge id and reconcile the artifacts.
Preserve meaning, provenance, and the distinct scope-specific values and their
temporal metadata. A shared identity across group and project scopes does not
mean collapsing their values into one artifact. For confirmed equivalent
project and group rules, the nearest usable scope supplies the whole value in
that project, as described by the Project Rules Loading Protocol.

Review any value or storage schemas that describe the affected knowledge,
including schema identifiers, references, descriptors, and dependent paths.
If schemas differ or the refactoring changes their meaning, show the differences,
propose a consistent schema, and obtain the user's decision on its meaning.
After approval, refactor applicable schemas, identifiers, anchors, paths,
indexes, and incoming and outgoing links as needed. Preserve schema-free
knowledge when a schema is unnecessary. Validate each defined schema using the
Knowledge Schema Standard, validate every applicable structured value and
descriptor, and check actual paths, links, identities, scopes, and preserved
values. Do not remove an independent scope-specific value as a duplicate.
Resolve ambiguity, broken dependencies, or an invalid schema before dependent
changes; do not invent meanings or silently fall back.

This protocol does not authorize rewriting artifacts outside the user's agreed
scope, change the project rules loading protocol, or introduce new mandatory
metadata. Use the existing artifact template and route operating-artifact
changes to Double Agent.

## Knowledge Schema Standard

For every new or changed knowledge item, assess whether a schema is needed for
unambiguous interpretation. Prefer a schema for composite values, nested
sections, lists of properties, or identifiers whose meaning needs explanation.
Propose and create one when it helps and its meaning is supported by the source.
Clarify unsupported meanings rather than inventing them. A simple value whose
meaning is clear from `Description` and the value itself need not have a schema.
Assessment is required; a `Schema` section is not. Do not migrate existing
schema-free artifacts solely because this guidance changed.

For newly authored composite knowledge, represent the value under `Values` as
nested Markdown subsections for groups and independent values. Represent a set
of properties of one value as a Markdown list of atomic entries, not a section
per property. Leaves contain atomic string representations, media links, or
retrieval commands, without commentary. Put supplemental explanations, examples,
exceptions and uncertainty in `Notes`; preserve conditions essential to applying
the knowledge in the represented value or its schema. A schema describes both
the structure and the meaning of its keys and list entries using `description`
and, where useful, `title`, `const` and `oneOf`. Descriptions are annotations;
schema validation alone cannot prove their semantic truth.

JSON Schema validates JSON instances, not Markdown itself. Before validation,
interpret the Markdown structure as the object or array described by the schema;
check that headings, lists and atomic values map unambiguously to that instance.
Do not guess conversions or execute a recorded command to validate its syntax or
schema; resolve ambiguity and obtain authorization for retrieval. Existing
`Value` artifacts and existing JSON descriptors remain valid without migration.

### Markdown Values Interpretation

For the new `Values` representation use the following deterministic mapping:

- The `## Values` section is a JSON object. Direct `###` headings are its
  property names; a heading with child headings is an object whose properties
  are the direct children. Heading text is the exact, case-sensitive key; do
  not derive keys from Markdown anchors. Increase heading level by one per
  nesting level, and use each key only once within its parent.
- A leaf contains exactly one atomic value or one flat Markdown unordered list
  of atomic values. A list maps to a JSON array in the same order. Do not mix
  child headings, list entries, and a leaf value within one section, or use
  nested lists. Empty sections and ambiguous structures require clarification.
- A plain single-line leaf or list item maps to its text as a JSON string,
  with surrounding whitespace removed. Preserve its spelling: `true`, `42`
  and `null` are strings, not inferred Boolean, numeric or null values. Use
  string constraints in the schema; do not coerce values from their appearance.
- A Markdown link to media maps to its destination as a JSON string; the link
  label is presentation only. Resolve relative destinations against the
  knowledge artifact when checking the target. A media link must be the entire
  leaf or list item; an ordinary path written as plain text stays plain text.
- A command value is a fenced code block with a nonempty language identifier,
  for example `sh`, as the entire leaf. Its JSON value is the exact code text
  inside the fence, without the fence or its language identifier. Lists contain
  only single-line atomic values and cannot contain command blocks. The schema
  description identifies a command and its expected result; the fence identifies
  the invocation language. Parsing or validating never runs the command.
- Use schema `description` annotations to identify the semantic role of each
  property and list item, including media references and commands. `oneOf`
  with `const` can describe individual list entries. Schema validation checks
  the mapped strings, arrays and objects; link existence, semantic correctness,
  command safety and results require separate checks.

An artifact may preserve both a command and a cached result as separate named
values, without fabricating the result. Keep observation time and validity
period for the cached value and follow the existing retrieval authorization
and temporal rules. Existing `Command` sections and retrieval metadata remain
valid; do not silently replace or execute them during interpretation.

When a knowledge artifact includes `Schema`, use **JSON Schema Draft 2020-12**
exclusively. `Schema` is optional and may remain undefined, including for
unstructured knowledge that does not currently need formalization.

- An absent or undefined schema is a valid state, not an artifact defect. Omit
  the entire `Schema` section when no schema is defined; do not add an empty
  block, `null`, an "undefined" marker or a permissive placeholder schema.
- Do not invent unsupported schema semantics, request a schema as a mandatory prerequisite, restructure
  existing knowledge or mark it draft merely because no schema is defined.
  The artifact may be complete with a free-form textual `Value`.
- Record a missing schema in `Notes` only when it creates a material limitation
  for the knowledge's intended use; schema absence alone needs no note.
- Apply the following standard and schema-validation requirements only when a
  schema is actually defined or explicitly selected. Content grounding, temporal
  metadata and other ordinary artifact requirements still apply.

- Write the schema as a JSON object in a fenced `json` block under `Schema`.
- Require the root declaration
  `"$schema": "https://json-schema.org/draft/2020-12/schema"`.
- Bind the schema to its knowledge artifact with a stable `$id`, for example
  `urn:double:knowledge:<knowledge-id>`, and describe the value it validates.
- Use a validator explicitly configured for Draft 2020-12. First validate the
  schema against that dialect's meta-schema, then validate the structured value
  or descriptor against the schema. Check semantic relationships and actual
  files separately where JSON Schema cannot express them.
- Do not substitute another dialect, a custom validation language, YAML or a
  free-form structure description for `Schema`. JSON descriptors in `Value`
  are data, not an alternative schema standard.
- If an input schema omits `$schema`, declares another dialect or fails
  validation, report it and resolve or explicitly convert it before dependent
  work. Do not guess the dialect, silently reinterpret it or bypass validation.

References:

- [Dialect declaration and `$schema`](https://json-schema.org/understanding-json-schema/reference/schema)
- [Draft 2020-12 meta-schema](https://json-schema.org/draft/2020-12/schema)

## Storage Schema Resolution

Resolve placement within the existing extraction step, before creating or moving files:

1. Establish the catalog root and ordinary or project-context destination from
   the request and applicable project knowledge. A storage schema describes
   placement within that root; it does not silently change the chosen catalog.
2. Identify any applicable storage-layout knowledge supplied by the user or
   referenced by the loaded project context. A public layout knowledge artifact
   can be used without moving it into `.double-rules/`. State the selected
   source and its applicability; do not invent a schema from incidental examples.
3. A layout knowledge artifact may express a directory and its artifact files
   as structured JSON in `Value`, with JSON Schema Draft 2020-12 under `Schema` validating
   that JSON. `Schema` describes its own artifact's value, not automatically
   the path of every knowledge artifact. Apply the layout only when its subject
   and scope match the current extraction.
4. Instantiate documented placeholders from confirmed context, then derive the
   output directory, filenames and artifact ids. A subject directory may contain
   several independent knowledge artifacts. Confirm the concrete paths under
   existing authorization; do not add a mandatory folder index or wrapper artifact.
5. Check the descriptor against its JSON Schema where present, then check the
   resolved paths, ids, anchors, unique filenames and catalog boundaries. JSON
   Schema checks the descriptor; actual file existence and content require
   separate filesystem checks. Do not allow placeholders, traversal or filename
   collisions to escape the selected catalog or overwrite existing artifacts.
6. If no applicable schema exists, use the default layout above. If an explicitly
   selected schema is invalid, unsupported, ambiguous or conflicts with another
   applicable schema, resolve the problem before writing; do not silently fall
   back. Schemas do not bypass artifact content contracts, approval or validation.
7. Register the actual artifact links in the appropriate catalog or project index.
   For an authorized migration, preserve ids and values, update incoming and
   outgoing links and remove the former active copies. Do not migrate other
   artifacts merely because a schema has become available.

## Permanent Free-of-Charge Rule

Every knowledge artifact belonging to the Double project must contain:

```yaml
access: free-of-charge
```

This value must not be changed to paid, subscription-only, member-only, or
otherwise chargeable access during the lifetime of the project. Other,
non-knowledge artifacts may use different access models.

## Knowledge Temporality

Every knowledge artifact must preserve a temporal state that connects:

```yaml
observed-at: <when-the-preserved-value-was-observed>
ttl: <human-readable-period-until-which-the-preserved-value-may-be-trusted>
retrieval-method: <optional-invocation-type-for-refreshing-the-value>
```

Rules:

- `observed-at` is required for both static and dynamic knowledge.
- `ttl` is required for both static and dynamic knowledge.
- `ttl` defines the trust horizon for the last acquired value: until this time, the knowledge may be treated as valid and trusted.
- `ttl` must be a clearly bounded, human-readable period from `observed-at`.
- `retrieval-method` is optional for both types and is included only when a concrete revalidation need exists.
- `retrieval-method` identifies the invocation type, for example `local-command`, `local-script`, `rest-api`, `mcp`, or `manual`.
- When a retrieval method is present, record the exact command, request, or procedure in the `Command` section.
- Observed values, dates, TTL values, and retrieval methods must come from the user, visible sources, or an actual authorized retrieval; the agent must not invent them.
- Use `YYYY-MM-DD` or an ISO 8601 date-time for `observed-at`, with greater precision when it matters.
- TTL is a horizon for trusting knowledge as valid, not a guarantee that it remains true throughout that period.
- A stale value remains preserved knowledge, but it must not be assumed current without revalidation.
- Revalidation may be manual or automated; the base workflow does not require automatic refresh.
- If a required temporal field is unknown, keep the artifact in `draft` and describe the gap in `Notes`.

## Knowledge Types

### Static Knowledge

Static knowledge has a comparatively long validity period and is deliberately
treated as unchanged during normal use. It still carries `observed-at` and
`ttl` and may eventually become stale.

Static does not mean timeless, universally true, infallible, or impossible to
revise. A retrieval method is optional and should be included only when it
serves a concrete revalidation need.

### Dynamic Knowledge

Dynamic knowledge has a comparatively short validity period, so its preserved
value must be interpreted in relation to when it was observed and when it
becomes stale. It uses the same temporal-state fields as static knowledge.

Dynamic does not mean continuous or predictable change and does not require
automatic retrieval. Its shorter validity period only makes revalidation
operationally relevant sooner.

## Project Rule Recognition and Publication

Within the existing extraction step, infer from the preservation request and
conversation whether the knowledge most likely establishes a rule for running
the current project through Double. Separately infer its scope: common to all
machines, or one or more named machine ids (including `double-agent`). Project-level knowledge includes facts, versions and change history as well
as instructions; do not require imperative wording or an explicit "rule" label.

Also identify the requested scope in the directory hierarchy:
project root, its immediate parent (nearest group), or its second parent (outer
group). A request for group rules requires the person to identify the intended
level if context does not already establish it. Reuse an explicit choice; do
not infer the group level merely from a default. Resolve the selected level's
`.double-rules/` as the destination root. Working outside the writable project
requires the applicable filesystem authorization; never bypass it.

- When both project-rule intent and scope can be identified, state the inferred
  classification and scope and ask the user to confirm before publication. Reuse
  explicit confirmation already given; never infer approval from silence.
- Treat "project knowledge", "project rules" and "at project level" as signals
  for `.double-rules/`. Infer common or named-machine scope from context and
  reuse existing authorization. If project intent is clear but scope is not,
  clarify scope instead of silently publishing in the ordinary catalog. Use
  ordinary knowledge only when project-context intent is absent.
- When the user explicitly requests a project or group rule, including conversion of an
  existing item, scope is required. Ask whether it is common or which machines
  it applies to if that scope has not been supplied or confirmed. Do not silently
  save it as ordinary knowledge or assume every machine is an addressee.
- After acceptance, use the existing knowledge artifact template, with its
  existing grounding, access and temporal requirements. Do not create a new
  rule artifact type, metadata schema, or mandatory content sections. A rule
  awaiting confirmation must not be registered as active.
- Publish under the selected level's `.double-rules/` at the path resolved by Storage Schema
  Resolution; the per-artifact directory is the default when no schema applies.
  Create the Markdown index if necessary and add its relative link under
  `Common Rules` or each confirmed machine-id heading. Common rules are loaded
  by all machines regardless of task; machine rules supplement them.
- For conversion, move the existing artifact, preserve its id, update catalog
  navigation and inbound relative links, and rebase its outgoing links. Remove
  the old active copy; do not keep competing authoritative values. Preserve
  source grounding and revalidate observation/TTL without inventing values.
- Validate the destination, confirmation, scope, index links, preserved identity,
  knowledge contract, and link integrity before declaring publication complete.

## Entry Protocol

Apply [Style Application Protocol](#Style%20Application%20Protocol) after rule loading and role/mode resolution, before substantive work.

Before extraction, the agent must confirm:

1. the knowledge subject or claim to extract
2. the available source material
3. interaction language
4. artifact language
5. whether the knowledge is `static` or `dynamic`
6. the proposed `<knowledge-id>`, applicable storage schema and resolved publication path
7. the selected mode
8. ordinary knowledge or confirmed project/group rule, its selected hierarchy level, and common or named-machine scope

The agent may infer a proposed target, type, or id from explicit context, but
must state the inference before using it when uncertainty could change the
artifact.

## Loading Order

1. this workflow
2. `.double/agents/machine-of-knowledge/knowledge-extraction/knowledge-extraction.md`
3. `.double/roles/machine-of-knowledge/knowledge-extractor-role.md`
4. `.double/registries/machine-of-knowledge/modes-registry.md`
5. selected mode definition
6. `.double/prompts/machine-of-knowledge/system/knowledge-extraction.md`
7. `.double/prompts/machine-of-knowledge/interaction/knowledge-extraction.md`
8. selected style, resolved through Style Application Protocol
9. `.double/templates/machine-of-knowledge/knowledge-template.md`

## Modes

To avoid duplicating common behavior, Machine of Knowledge reuses the Machine
of Ideas mode definitions:

- `brainstorm`
- `explain`
- `strict-research`
- `validation`
- `editor`

Default mode: `strict-research`.

## Human Clarification Loop

- Ask the smallest useful set of questions in conversation.
- Assess completeness; when material gaps or uncertainty remain, describe them and whether clarification is needed in `Notes`.
- Integrate answers into the appropriate section or frontmatter and revise or omit `Notes` accordingly.
- An unresolved gap may remain only when the artifact clearly describes it and is not misleading.

## Step 01: Knowledge Extraction

- step-id: `01-knowledge-extraction`
- agent: `knowledge-extraction-agent`
- role: `knowledge-extractor-role`
- default-mode: `strict-research`
- allowed-modes: `brainstorm`, `explain`, `strict-research`, `validation`, `editor`
- required-inputs: `knowledge-subject`, `source-material`, `interaction-language`, `artifact-language`, `knowledge-type`, `knowledge-template`
- produced-output: `knowledge-artifact`
- output-location: the ordinary catalog or project-rule path selected below
- template: `.double/templates/machine-of-knowledge/knowledge-template.md`

### Extraction Rules

- Separate the knowledge claim from context, sources, interpretation, and unresolved uncertainty.
- Preserve source grounding and do not invent evidence, values, dates, or retrieval methods.
- Prefer one focused knowledge item over a broad knowledge system.
- Apply only the structure necessary to preserve and interpret the knowledge honestly.
- Follow the template's allowed fields, sections and conditional elements exactly; do not add extra fields or sections. Keep version history in a separate knowledge artifact, not the version knowledge.
- Retrieve or revalidate a value only when the user has authorized the necessary action and the required tool is available.

### Completion Conditions

The step is complete when:

- the artifact follows the knowledge template
- all frontmatter fields and top-level sections are allowed by the template, required elements are present, and optional elements are justified
- `Notes`, when needed, contains supplemental context, examples, exceptions or material uncertainty; omit it when there are no additions. Version knowledge contains no embedded changelog
- the need for a schema was assessed; a useful, source-grounded schema is provided where appropriate
- its directory and filename follow the selected storage schema, or default Double naming when no schema applies
- every included or selected schema declares JSON Schema Draft 2020-12 explicitly, has a knowledge-bound `$id`, and passes meta-schema validation
- structured values and layout JSON satisfy any defined applicable schemas; schema absence or an undefined schema does not block completion
- actual artifact paths, ids, anchors and index links agree
- `access: free-of-charge` is present
- its knowledge type is explicit
- `observed-at` and `ttl` are present for both static and dynamic knowledge
- the static or dynamic classification is consistent with the relative length of the validity period
- `retrieval-method` is present only when a concrete revalidation need justifies it
- statements and values are grounded in visible sources or user input
- no unresolved gap makes the artifact misleading

There is no automatic next step. After completion, offer
validation, revalidation of stale knowledge, or extraction of another knowledge
item.

## Artifact Contract

### knowledge-artifact

- kind: `knowledge-artifact`
- produced-by: `knowledge-extraction-agent`
- required-frontmatter: `id`, `kind`, `status`, `produced-by`, `interaction-language`, `artifact-language`, `type`, `access`, `value-type`, `observed-at`, `ttl`
- optional-frontmatter: `double-repository` (fixed template value; older artifacts may omit it), `project-repository`, `retrieval-method`, `derived-from`
- publication-path: resolved by Storage Schema Resolution inside the selected catalog; per-artifact directory layout is the default
- access-value: `free-of-charge`

## Style Selection as Project Knowledge

These rules cover standing preferences. A choice for a single plan belongs
to that plan in Machine of Goals. Keep the existing rule intact and resolve
it again on return to independent knowledge work.

A style selection is an ordinary prescriptive project/group rule. Use the
existing knowledge template and index, not a new configuration format. State
its scope (all machines, a named machine, or a named role) and style ID
such as `precise-repr-plan`. Put all-machine rules under Common
Rules and named-machine or role rules under the relevant machine heading. Do
not copy style recommendations into the rule or create a project-local style.
Before publication, inspect the referenced file and explain unavailable-style
fallback. Store the selection only within the authorized rule scope. Apply
Style Application Protocol when consuming the rule, including selection by
scope before specificity and replacement without inheritance.

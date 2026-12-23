---
id: gitclarity
kind: plan-model
style: precise-repr-plan
status: stable
template-id: plan-model-template
project-id: double
produced-by: machine-of-goals/plan-synthesis-agent
interaction-language: ru
artifact-language: en
goal-id: git-double-integration
branch: incremental-inspection
plan-revision: 9
derived-from:
  - ./git-double-integration.md
  - ./path-options.md
  - ../../../scripts/git-double
  - ../../../scripts/test-git-double.py
  - ../../../scripts/scripts.md
---

# Plan: Git Double Integration / incremental-inspection

Goal: [Git Double Integration](./git-double-integration.md)

## Conditions

### Initial State

- A local Git checkout, Python 3.9+ and the existing script, tests and instructions
  are available. Preserve working changes and the document visibility policy.
- S01–S02 model the baseline capabilities whose original plan was lost.
  Their reconstruction basis and current observations are recorded in the
  [reconstructed baseline](./git-double-integration.md#Reconstructed%20baseline%20—%202026-11-09).
  Missing historical dates, approvals and execution contracts remain unknown.
- Version, tag and GitHub Release inspection and executor permission integration
  require design and implementation.

### Target State

- One usable `git double` entry point covers document visibility and read-only
  comparison of local versions, local tags, remote tags and GitHub Releases.
- Indexed project knowledge documents exact commands and effects; agreed
  inspection commands have verified narrow executor permissions.

### Success Criteria

- All required outcomes in goal sections 5–6 have applicable evidence, including
  unknown-source handling, tag identity comparison, permission boundaries and
  preservation of existing visibility behavior.
- Use isolated integration tests, reviewed CLI examples and selected-executor
  checks. Identify explicit user statements when documentary evidence is unavailable.

## Selection and Control Boundaries

- Proposed path: [incremental extension](./path-options.md#3.1.%20Path:%20Incremental%20Extension).
  A composed facade remains an alternative; choosing it requires model review.
- Full entry is [S01](#S01:%20Local%20Visibility). Recommended continuation is [S03](#S03:%20Inspection%20Contract)
  after checking applicability of the reconstructed S01–S02 outputs. Reuse
  existing outputs instead of recreating code or inventing historical execution.
- Planning does not install an alias, start a watcher, configure permissions,
  modify local refs, fetch, push or publish. Network/authentication controls remain applicable.
- At execution, validate each observed stage output before proceeding. Stop on
  ambiguous version sources, unsupported repository selection, missing required
  access or a permission policy broader than the agreed commands.
- Executor, project scope and exact allowed invocations are selected with the
  user in S06 before configuration. No broad shell/interpreter permission.
- Release preparation/publication remains owned by the existing release process.
  Reuse [version/changelog rules](../../../knowledge/machine-version-and-changelog-locations/machine-version-and-changelog-locations.md).
- Distribution of the helper to other projects and systemic integration for
  project W are outside this plan; they require a separate goal.
- Parent context: [release-infrastructure plan](../plan.md).
  This plan does not insert a new executable stage into that parent. A future
  integration must explicitly agree its entry, returned outputs and continuation.

## Stages

| Stage                                                                 | Type | Input                                 | Output                                                   | Next                                        |
| --------------------------------------------------------------------- | ---- | ------------------------------------- | -------------------------------------------------------- | ------------------------------------------- |
| [S01: Local Visibility](#S01:%20Local%20Visibility)                   | 🔹   | Local Git/document scope              | Opt-in check/sync/watch implementation                   | [S02](#S02:%20Baseline%20Contract)          |
| [S02: Baseline Contract](#S02:%20Baseline%20Contract)                 | 🔹   | S01 outputs                           | Isolated regression checks and setup instructions        | [S03](#S03:%20Inspection%20Contract)        |
| [S03: Inspection Contract](#S03:%20Inspection%20Contract)             | 🔹   | Applicable baseline and release rules | CLI, source and comparison contracts                     | [S04](#S04:%20Local%20Release%20Inspection) |
| [S04: Local Release Inspection](#S04:%20Local%20Release%20Inspection) | ♾️   | S03 contract                          | Local versions and tags inspection                       | [S05](#S05:%20Remote%20Comparison)          |
| [S05: Remote Comparison](#S05:%20Remote%20Comparison)                 | ♾️   | S04 outputs                           | Remote tags, Releases and discrepancy report             | [S06](#S06:%20Agent%20Integration)          |
| [S06: Agent Integration](#S06:%20Agent%20Integration)                 | 🔹   | Stable inspection commands            | Indexed rules, usable entry point and scoped permissions | [S07](#S07:%20Goal%20Acceptance)            |
| [S07: Goal Acceptance](#S07:%20Goal%20Acceptance)                     | 🔹   | S01–S06 evidence                      | Goal-wide validation and documented limits               | End                                         |

## S01: Local Visibility

Provide local maturity-based visibility without changing document contents or the index.

### Input Conditions

#### S01-I01: Local Repository

- Establish the selected Git root, document scopes and opening-frontmatter status policy.

### Actions

- Provide read-only `check`, scoped `sync` and optional polling `watch` in
  [git-double](../../../scripts/git-double); reuse applicable existing code.
- Manage only the dedicated local exclusion block, preserve outside-scope rules
  and exempt tracked files. Report conflicting external ignore rules.
- Preserve the simple parser, literal path handling and documented limitations.

### Output Conditions

#### S01-O01: Visibility Boundary

- Verify draft/ready transitions, tracked exemptions, stale rule cleanup and read-only check; verify no content, staging or unrelated ignore-rule changes.

### Transitions

Continue to S02 when visibility behavior and the baseline checks match the
documented scope. Return implementation or rule conflicts to S01; do not broaden
the managed paths silently.

## S02: Baseline Contract

Establish reproducible checks and contributor instructions for the visibility interface.

### Input Conditions

#### S02-I01: Visibility Available

- Establish S01-O01 against the candidate script and inspect existing tests and documentation.

### Actions

- Reuse and, where needed, complete the [isolated integration tests](../../../scripts/test-git-double.py).
- Check setup choices, default roots, explicit paths, exit codes, idempotence,
  malformed blocks, polling and clean interruption against the script.
- Keep [script documentation](../../../scripts/scripts.md) aligned; explain
  per-clone setup, polling delay, force-add and lack of Git backup for ignored drafts.

### Output Conditions

#### S02-O01: Reproducible Baseline

- Run `python3 scripts/test-git-double.py` in the project root; inspect actual test coverage and documentation. Record gaps rather than treating passing tests as proof of every edge case.

### Transitions

Continue to S03 when baseline tests and contributor instructions are reviewable.
Repair regressions or documentation mismatches before continuing.

## S03: Inspection Contract

Define the complete helper command interface: preserve existing document-ignore
commands and design new read-only version/release inspection commands.

### Input Conditions

#### S03-I01: Applicable Baseline

- Establish S01-O01 and S02-O01; read goal criteria and existing version, tag, changelog and packaging contracts.

### Actions

Describe each existing or proposed command as a separate review item within S03. These items
expand the existing design action; they are not new execution stages. For each,
specify invocation/options, source provenance, human/JSON output, errors, exit
codes, read/write boundaries and acceptance fixtures. Review items independently;
all eight feed the common S03-O01 contract. The goal's
[Current State](./git-double-integration.md#4.%20Current%20State) summarizes
the accepted design review and remaining implementation status; this plan
and its linked source/tests retain the reusable contract.

1. **`check` — Ignore Inspection.** Preserve the existing read-only check of
   Git visibility against document status: untracked drafts should be ignored,
   release-candidate/stable documents visible, tracked files exempt. Specify
   scope, mismatch diagnostics and existing exit codes from the actual script.
2. **`sync` — Ignore Management.** Preserve the existing command that adds
   untracked draft paths to the managed block in local `info/exclude` and removes
   obsolete entries when status/tracking/existence changes. Preserve unrelated
   rules and out-of-scope entries; do not alter the index or document contents.
3. **`watch` — Continuous Ignore Management.** Preserve optional polling sync,
   explicit scope, `--interval`, transition reporting and Ctrl-C interruption.
   It changes local exclusions like sync; do not classify it as read-only.
4. **`versions` — Local and Remote Machine Versions.** Limit this command to
   the main Double source project and its forks. Resolve each machine's current
   version knowledge through applicable Double project rules, verify that the
   knowledge exists and is usable, and show two entries per machine: local
   knowledge version and remote version from the selected project's GitHub tags.
   Report missing knowledge, missing tags and unavailable remote access distinctly.
   Do not inspect installed consumer-project machines or add a `--ref` mode.
   Show the latest stable and additionally the latest RC when numerically newer
   than stable (or when no stable exists); exclude dev from this summary.
5. **`tags` — Local Tags.** Define local tag inventory, annotation and tag-object
   identity, peeled commits and strict tagged version/changelog checks.
6. **`remote-tags` — Remote Tags.** Define explicit remote selection, supported
   read transports/authentication, direct/peeled identities and unavailable
   sources, without fetching or changing local refs.
7. **`releases` — GitHub Releases.** Define repository selection, authentication,
   pagination, draft/prerelease visibility, URLs/assets and source errors.
8. **`compare` — Source Comparison.** Combine the four source contracts into
   one comparison per machine; specify discrepancy codes, partial results,
   unknown prerequisites and aggregate exit status. Review after items 4–7.

The existing ignore interface is reused from S01–S02, not implemented again.
Ignoring affects untracked file visibility during ordinary Git add/commit work;
tracked files remain exempt and force-add remains possible. No separate new
`ignore` command or commit hook is implied.

Keep the new inspection commands consistent in human/JSON schema and 0/1/2
exit-code rules. Preserve existing ignore command syntax/output; do not assume
these commands already support JSON. Unknown is not absent. Keep check/sync/watch lightweight and do not
execute release tooling merely to inspect state.

### Output Conditions

#### S03-O01: Inspection Specification

- Review a complete CLI/output contract covering existing check/sync/watch,
  their distinct read/write effects and regression checks, plus all four new
  inspection sources, mismatches, unavailable sources and unsupported inputs. Resolve design choices before implementation; return model changes to review.
- Require the accepted design to distinguish local versions, local tags,
  remote tags and GitHub Releases; incomplete or unavailable sources are unknown,
  not absent. Verify command, source, output/error and read/write boundaries
  against the reviewed contract.

### Transitions

Proceed to S04 only after the combined command contract and material design
choices are accepted. Return scope or interface changes to plan review before
implementation.

## S04: Local Release Inspection

Expose local machine versions and release tag identity with reproducible source checks.

### Input Conditions

#### S04-I01: Local Contract

- Establish S03-O01 and available fixture repositories/version knowledge.

### Actions

- Implement resolved machine versions with source paths and working-tree versus
  committed/tagged provenance, reusing ordinary lookup and strict release rules appropriately.
- Inspect local annotated/lightweight tags, tag objects, peeled commits, channels
  and annotations. Compare the corresponding tagged version and changelog contract.
- Keep local preparation claims limited to the checks actually made.

### Output Conditions

#### S04-O01: Local Inspection Evidence

- Use isolated fixtures for valid and conflicting version sources, dirty worktrees, missing/incorrect annotations, channel mismatches and tagged-tree differences. Verify reads preserve refs, index and configuration.
- Attribute observations and test results to the exact candidate. A local
  discrepancy is reported, not repaired by an inspection command.

### Transitions

Continue to S05 when local inspection fixtures pass and the read-only boundary
is intact. Keep remote sources outside S04 claims.

## S05: Remote Comparison

Compare remote tag identity and GitHub Release state with local machine state.

### Input Conditions

#### S05-I01: Local Inspection

- Establish S04-O01 and the S03 repository, transport and availability contract.

### Actions

- Read remote tags without fetching or changing local refs; retain annotated
  tag-object and peeled-commit identities.
- Read GitHub Releases separately, including tag association, draft/prerelease,
  URL and published asset inventory; handle all pages.
- Produce one comparison per machine: local-only/remote-only tags, conflicting
  identities/targets, missing Releases and version/channel discrepancies.
- Preserve useful partial results while reporting authentication, network and
  rate-limit errors as unavailable/unknown sources with appropriate error exit codes.

### Output Conditions

#### S05-O01: Four Source Comparison

- Test deterministic transport fixtures for agreement, all discrepancy classes, pagination and failures; check human/structured output and exit codes. Perform an authorized read-only live smoke check when access is available; unavailable live evidence remains an explicit limitation.
- Treat incomplete or DNS-unavailable remote sources as unknown rather than
  absent. Verify that remote inspection performs no fetch or local ref mutation.

### Transitions

Proceed to S06 when deterministic comparison checks pass and any live-access
limitation is explicit. Never infer absence from an unavailable source.

## S06: Agent Integration

Make the inspected interface usable by contributors and agents under an agreed permission boundary.

### Input Conditions

#### S06-I01: Stable Commands

- Establish S05-O01 and updated command documentation; obtain the user selection of executors, project scope and exact inspection invocations.

### Actions

- Document exact commands, scopes, prerequisites, effects and errors as project
  knowledge under `.double-rules/`, indexed for applicable agents/machines using
  the Machine of Knowledge contract when that work is undertaken.
- Provide and verify the chosen `git double` setup; do not assume an alias already exists.
- Apply only the selected executor's narrowly scoped policy after the required choices.
  Test the actual entry point and transitive operations, including alias resolution.
- Verify allowed inspection commands run without repeated confirmation and that
  sync/watch, arbitrary shell/hooks, ref mutation, push and publication are outside the grant.
  Use policy inspection, dry runs or disposable fixtures for negative checks.

### Output Conditions

#### S06-O01: Usable Scoped Integration

- Provide indexed usage knowledge, setup evidence and selected-executor permission checks. Markdown instructions alone and repeated sandbox escalation do not establish confirmation-free execution. Stop if the executor cannot express the required boundary.
- Verify the selected executor allows only the reviewed invocation set and
  continues to exclude sync/watch, arbitrary shell or hooks, ref mutation, push
  and publication unless separately authorized.

### Transitions

Proceed to S07 only after the user-selected executor, scope and commands have
positive and negative permission evidence. Stop and return to S06 if the allowed
boundary is broader than agreed.

## S07: Goal Acceptance

Validate the combined behavior against the goal rather than assuming individual features establish completion.

### Input Conditions

#### S07-I01: Integrated Evidence

- Establish applicable S01-O01 through S06-O01 and identify the exact candidate and executor configuration.

### Actions

- Run the baseline and new inspection regression suites, compare CLI help/examples
  with documentation, and review evidence for every required target and success criterion.
- Verify scope preservation, read/mutation separation, unknown-source handling,
  per-machine comparisons and permissions against the final candidate.
- Record unresolved gaps, evidence limits and the final validation decision in
  the authorized realization; return changed requirements or boundaries to review.

### Output Conditions

#### S07-O01: Goal Criteria Decision

- Require applicable local test evidence, inspection/comparison evidence, usable setup, indexed rules and positive/negative executor checks. A script or successful network call alone is insufficient; incomplete required outcomes leave the goal unaccepted.
- Map every applicable goal criterion to evidence or a specific gap. Do not
  accept the goal while permission checks or required live-source outcomes remain
  unverified.

### Transitions

End with acceptance only when all applicable goal criteria are supported.
Otherwise retain the precise gaps and return each failure to its responsible
stage for a separately reviewed repair.

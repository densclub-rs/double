---
id: installproof
kind: plan-model
style: precise-repr-plan
status: release-candidate
template-id: plan-model-template
project-id: double
produced-by: machine-of-goals/plan-synthesis-agent
interaction-language: ru
artifact-language: en
goal-id: double-installer-validation
branch: main
plan-revision: 9
derived-from:
  - ./double-installer-validation.md
  - ./path-options.md
---

# Plan: Double Installer Validation / main

Goal: [Double Installer Validation](./double-installer-validation.md).
Paths: [Path options](./path-options.md).

## Conditions

### Initial State

The installer and test infrastructure exist. Inspect the candidate, existing
scenarios, release gate and available environments before selecting checks or
changes.

### Target State

Local checks, required cross-platform CI and an exact-candidate release gate
provide attributable validation evidence. An authorized release can be checked
against its published assets; results and gaps return to the parent goal.

### Success Criteria

Meet each applicable criterion in the [validation goal](./double-installer-validation.md).
Unavailable local environments and missing release evidence remain explicit
gaps, not passes.

## Selection and Control Boundaries

- Review this model and select any applicable path and entry before execution.
- Stop for missing inputs, unsafe operations, unavailable evidence or actions outside the authorized scope.
- Publication, host changes and real installations require explicit authorization.
- Prefer documentary evidence; identify an explicit user statement when used as a fallback.

- Parent entry: [S06](../plan.md#S06:%20Validate%20and%20document%20the%20installer) supplies the candidate and scenarios; return validation evidence and gaps for the parent goal decision. S04 is conditional on an authorized release; S05 may consolidate available evidence without S04, while recording release verification as outstanding.

## Stages

| Stage | Type | Input | Output | Next |
| --- | --- | --- | --- | --- |
| [S01: Prepare and run local scenarios](#S01:%20Prepare%20and%20run%20local%20scenarios) | ♾️ | Installer candidate, tests and available local environments are identified. | Executed checks have reproducible results and coverage gaps are explicit. | S02 |
| [S02: Establish the release validation matrix](#S02:%20Establish%20the%20release%20validation%20matrix) | ♾️ | Shared scenarios and candidate commit are available. | Required jobs report results tied to the exact candidate and missing or failing rows block release. | S03 |
| [S03: Prepare the installer release gate](#S03:%20Prepare%20the%20installer%20release%20gate) | 🔹 | The candidate and required test contract are available. | The release gate requires the exact candidate to pass required checks before publication. | S05, or S04 if release is authorized |
| [S04: Verify an authorized release](#S04:%20Verify%20an%20authorized%20release) | ♾️ | S03 gate and passing required evidence exist, and publication is explicitly authorized. | Published assets match the tested candidate and verification evidence is available. | S05 |
| [S05: Consolidate validation evidence](#S05:%20Consolidate%20validation%20evidence) | ♾️ | Applicable local, CI and release results are available. | Evidence and limitations support an explicit parent goal validation decision. | End |

## S01: Prepare and run local scenarios

Run local lifecycle scenarios and establish actual host/VM coverage.

### Input Conditions

- S01-I01: Installer candidate, tests and available local environments are identified. Check the applicable goal, prior outputs and authorization.

### Actions

Run shared lifecycle scenarios locally and record actual platforms and unavailable environments.

### Output Conditions

- S01-O01: Record the host/VM operating system, actual architecture, test commands, scenario results and unavailable environments. An unavailable environment is a gap, not a pass; verify against logs or an identified user statement.

## S02: Establish the release validation matrix

Require CI to report complete, candidate-specific results for every required platform row.

### Input Conditions

- S02-I01: Shared scenarios and candidate commit are available. Check the applicable goal, prior outputs and authorization.

### Actions

Provide required Linux, macOS and Windows Git Bash CI across intended architectures, including applicable live-package and isolated cron checks.

### Output Conditions

- S02-O01: Required Linux, macOS and Windows Git Bash jobs across x86_64 and ARM64 report results for the exact candidate. Every required row passes; a missing, skipped or failing row blocks release. Verify workflow output against the candidate commit.

## S03: Prepare the installer release gate

Make the release workflow fail closed on missing or failing required checks.

### Input Conditions

- S03-I01: The candidate and required test contract are available. Check the applicable goal, prior outputs and authorization.

### Actions

Prepare versioning, package, checksum and a fail-closed release workflow.

### Output Conditions

- S03-O01: The gate binds publication to the exact candidate and blocks on missing or failing required checks without silent skip or continue-on-error. Verify with workflow inspection and failure fixtures.

## S04: Verify an authorized release

When separately authorized, verify the release assets against the tested candidate.

### Input Conditions

- S04-I01: S03 gate and passing required evidence exist, and publication is explicitly authorized. Check the applicable goal, prior outputs and authorization.

### Actions

Publish the selected release and verify downloaded assets, checksums, source identity and disposable lifecycle behavior.

### Output Conditions

- S04-O01: For an authorized release, verify tag/commit identity, package membership, checksum and disposable install smoke against the tested candidate. If no release is authorized, leave this condition outstanding; verify from published assets and attributable run evidence.

## S05: Consolidate validation evidence

Return a criterion-by-criterion evidence and gap assessment to the parent goal.

### Input Conditions

- S05-I01: Applicable local and CI results or explicit coverage gaps are available; include release verification when performed and record it as outstanding otherwise. Check the applicable goal, prior outputs and authorization.

### Actions

Document coverage, remaining gaps and usage knowledge; return evidence to the parent goal.

### Output Conditions

- S05-O01: Map each applicable goal criterion to evidence or a specific gap, retaining tool/runner versions, actual architecture and logs. Distinguish fixtures from real releases and scheduler runs. Missing required release evidence remains outstanding; verify the handoff against the linked goal.

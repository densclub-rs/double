---
id: doublebootstrap
kind: plan-model
style: precise-repr-plan
status: stable
template-id: plan-model-template
project-id: double
produced-by: machine-of-goals/plan-synthesis-agent
interaction-language: ru
artifact-language: en
goal-id: double-system-installer
branch: main
plan-revision: 4
derived-from:
  - ./double-system-installer.md
  - ./path-options.md
---

# Plan: Double System Installer / main

Goal: [Double System Installer](./double-system-installer.md)

## Conditions

### Initial State

A Double Installer script and release packaging exist; a published system
bootstrap and its installation contract are not established. Inspect the
candidate, release behavior and target environment before choosing changes.

### Target State

A reviewed shell bootstrap installs the supported distribution entry point for
the selected user or system scope and displays instructions for separate,
user-initiated invocation without launching it automatically.

### Success Criteria

Meet the applicable [goal success criteria](./double-system-installer.md#6.%20Success%20Criteria).
First-iteration Linux/macOS evidence is partial while required Windows Git Bash
coverage or any other applicable criterion remains unverified.

## Selection and Control Boundaries

- Recommended path: [published release asset](./path-options.md#3.1.%20Path:%20Bootstrap%20from%20a%20published%20release%20asset), using existing installer packaging. [Versioned bundle](./path-options.md#3.2.%20Path:%20Bootstrap%20from%20a%20versioned%20distribution%20bundle) and [pinned repository source](./path-options.md#3.3.%20Path:%20Bootstrap%20from%20a%20pinned%20repository%20source) remain alternatives requiring model revision before their execution.
- Entry stage: [S01](#S01:%20Define%20Distribution%20Contract). Each subsequent stage requires accepted output of its predecessor.
- First iteration covers Linux and macOS, both user and system scopes. Windows Git Bash support, its system-wide path, PATH handling and platform evidence belong to a second iteration; do not claim the overall goal fully achieved until those requirements are verified and accepted.
- A previous plan note refers to S01 realization decisions and evidence, but no corresponding realization record is present in this checkout. Treat those outcomes as unverified and re-establish applicable inputs in S01.
- Resolve release selection, hosting, installation locations, permissions, dependencies, integrity and replacement semantics in S01; present material choices for user decision. If these decisions materially change this plan, revise and review it before further action.
- Work covers bootstrap, its documentation, tests and necessary release integration. The installed installer retains machine management. Do not automatically launch it, implement future distributions, publish a release, or perform system-wide installation without the applicable separate authorization. Missing tools, unavailable platforms or unsafe/conflicting existing files stop the affected action and are reported.
- Validate each observed stage output before continuing. User consent for the exact model and a separate authorized start are required before execution.
- Prefer source, release records, logs and platform observations; identify an explicit user statement when used as a fallback.

## Stages

| Stage | Type | Input | Output | Next |
| --- | --- | --- | --- | --- |
| [S01: Define Distribution Contract](#S01:%20Define%20Distribution%20Contract) | 🔹 | Goal and release evidence | Reviewed distribution and installation decisions | [S02](#S02:%20Implement%20Bootstrap) |
| [S02: Implement Bootstrap](#S02:%20Implement%20Bootstrap) | ♾️ | Accepted contract | Bootstrap and documentation | [S03](#S03:%20Validate%20Installation) |
| [S03: Validate Installation](#S03:%20Validate%20Installation) | ♾️ | Bootstrap and test environments | Platform and failure evidence | [S04](#S04:%20Prepare%20Distribution) |
| [S04: Prepare Distribution](#S04:%20Prepare%20Distribution) | ♾️ | Accepted validation evidence | Reviewable publication package and goal assessment | End |

## S01: Define Distribution Contract

Define release selection, installation scope and invocation boundaries.

### Input Conditions

- S01-I01: The goal, path catalog and approved model are available; inspect their linked contents.
- S01-I02: The existing installer and release packaging can be inspected; identify actual sources and verify available release assets before relying on them.

### Actions

Inspect release and hosting options and define the initial artifact selection, integrity check, shell/tool requirements, installation paths and invocation for Linux and macOS in each scope. Specify permissions, existing-file and failure behavior, and the boundary for future variants and deferred Windows support. Review applicable decisions and evidence from the predecessor without presenting historical actions as new. Present material choices and obtain decisions before dependent work; document them in the appropriate existing stage record. Do not treat a same-source checksum as independent authenticity proof.

### Output Conditions

- S01-O01: A coherent, user-decided first-iteration contract covers release selection, hosting, tools, integrity, both scopes on Linux and macOS, replacement, failure reporting and separate invocation, and records Windows as deferred; check decisions and sources in the stage record.
- S01-O02: The contract fits the goal and approved model, or a material change is returned to model revision and review; compare it with the linked goal and model.

### Transitions

Proceed to S02 only after the user accepts the contract. Return material changes
in distribution, scope or permissions to plan review.

## S02: Implement Bootstrap

Implement the bootstrap and instructions against the accepted contract.

### Input Conditions

- S02-I01: S01 outputs are verified and accepted; inspect their evidence and decisions.
- S02-I02: Required repository files and development tools are available; inspect the checkout and tool availability.

### Actions

Implement the bootstrap and appropriate release integration against the accepted contract. Document the entry point, dependencies, scope, invocation, failure and integrity limitations. Add meaningful tests for selection, installation, errors, existing files and the no-launch boundary. Preserve unrelated files and downstream installer responsibilities.

### Output Conditions

- S02-O01: Source and documentation implement the accepted contract, including separate invocation; inspect changes against S01 and the goal.
- S02-O02: Relevant automated tests pass or outstanding failures are recorded; inspect test commands and results.

### Transitions

Proceed to S03 when the implementation and tests meet S02 outputs. Repair
failures in S02 before validating installation.

## S03: Validate Installation

Verify installation and separate invocation across available target environments.

### Input Conditions

- S03-I01: S02 outputs are verified and accepted; inspect source, documentation and test evidence.
- S03-I02: Test environments and safe installation locations are available or their absence is recorded; verify access before action.

### Actions

Exercise documented bootstrap and separate invocation for user and system scopes across Linux and macOS. Check download/setup failure reporting, existing-file handling and no automatic launch. Use isolated test locations or explicit authorization for system changes. Record exact environments, commands and results; distinguish fixture, CI and actual platform evidence. Windows Git Bash is deferred to the second iteration; stop short of claiming it or any other untested environment was verified.

### Output Conditions

- S03-O01: Evidence demonstrates the documented flow, separate invocation and both scopes on Linux and macOS, or explicitly identifies missing evidence; record Windows as deferred and review results against the goal criteria.
- S03-O02: Error and safety behaviors are checked and any failures or limitations are recorded; inspect test and observation results.

### Transitions

Proceed to S04 with evidence for available platforms and scopes. Record an
unavailable required environment as a gap; do not claim full goal success.

## S04: Prepare Distribution

Prepare a reviewable package and assess the goal against recorded evidence.

### Input Conditions

- S04-I01: S03 results are verified and accepted, including explicit limitations; inspect stage evidence.
- S04-I02: The release and hosting contract from S01 is available; verify the intended publication inputs.

### Actions

Prepare and check the distribution material and instructions for review. Assess first-iteration results and the goal's success criteria using the evidence, including adaptability of the distribution boundary. Record Windows as an outstanding second-iteration obligation. If publication is needed to satisfy the selected hosting contract, present the exact release and obtain separate authorization before publishing; verify the actual published entry point afterward. Record unmet criteria rather than inferring completion from preparation.

### Output Conditions

- S04-O01: The distribution material and instructions are reviewable and consistent with the accepted contract; inspect artifacts and checks.
- S04-O02: The goal assessment identifies evidence and acceptance for each applicable criterion, including availability of the entry point, or records the precise remaining blocker; compare with the goal and actual release evidence.

### Transitions

Return the assessment to the goal. Publish only after separate authorization.
If any applicable criterion remains unverified, report the gap rather than
claiming full achievement.

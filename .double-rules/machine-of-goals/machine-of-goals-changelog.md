---
id: machine-of-goals-changelog
kind: knowledge-artifact
status: stable
produced-by: machine-of-knowledge/knowledge-extraction-agent
double-repository: https://github.com/densclub-rs/double
project-repository: https://github.com/densclub-rs/double
interaction-language: ru
artifact-language: en
type: static
access: free-of-charge
value-type: text
observed-at: 2026-12-20
ttl: one month
derived-from:
  - user-approved stable navigation release 0.0.26 on 2026-11-25
  - user-approved stable release 0.0.25 changelog on 2026-11-25
  - user-approved cross-machine style contract refactoring on 2026-11-23
  - .double-rules/machine-of-goals/machine-of-goals-version.md
  - knowledge/machine-version-and-changelog-locations/machine-version-and-changelog-locations.md
  - git history and local annotated machine tags inspected on 2026-10-28
---

# machine-of-goals Changelog

## Description

Changes recorded for the `machine-of-goals` module.

## Value

### 0.0.31 — 2026-12-20

- Preserve the selected style ID across plan revisions and exchange.
- Support read-only validation and optional manual execution without a journal while retaining approval and evidence checks.

### 0.0.30 — 2026-12-19

- Link each adopted immediate subgoal from its parent goal. Keep one entry across the parent's plans while any current plan uses it, and keep candidates separate.

### 0.0.29 — 2026-12-18

- Promote the Machine of Goals contracts to stable.
- Link to plans by relative filename and to stages and substages by their full readable Markdown headings. Preserve stage IDs and historical approval evidence.

### 0.0.28-rc — 2026-12-05

- Advance a goal and its existing workflow artifacts to release-candidate when its first plan is saved and to stable when authorized realization starts. New artifacts inherit the reached status.
- Keep deferred approvals at release-candidate and verify the approved plan digest across the automatic status change at realization start.

### 0.0.27-rc — 2026-12-04

- Adopt Machine of Goals through a recent project case or a new task, using the team's existing tools and records.
- Specify what a transferable check must establish and where another project may choose its own method.
- Record useful partial outcomes, outstanding work and its current relevance; let the user continue, defer or close with partial achievement.
- Track document maturity separately from execution progress and preserve compatibility with older realization records.

### 0.0.26 — 2026-11-25

- Fix 13 broken navigation links across seven Machine of Goals overview pages so users can browse the installed machine offline.
- Add a regression test that checks local links and anchors in the packaged overview pages.

### 0.0.25 — 2026-11-25

- Promote Machine of Goals 0.0.25 from release candidate to stable.
- Mark all Machine of Goals operating artifacts as stable.

### 0.0.25-rc — 2026-11-23

- Apply configurable global styles while preserving planning, execution, approval, and validation contracts.
- Refresh the selected style at task boundaries and use the default style with a warning when unavailable.
- Preserve Double and project repository metadata in goal artifacts and exchange packages.

### 0.0.24-rc — 2026-11-19

- Subdivide any plan stage during execution while continuing the same realization and preserving its history and evidence.
- Present substages as nested descriptions and icon-marked overview rows with stable hierarchical identifiers.
- Synchronize substage records, current-stage navigation and renewed plan approval without creating a successor or local plan copy.
- Verify applicable earlier evidence, required substage outputs and parent integration conditions before accepting the parent result.

### 0.0.23-rc — 2026-11-18

- Describe existing automatic mechanisms with their plan coverage, usage, checks, permissions, evidence and known gaps.
- Distinguish mechanism availability, coverage, verification and invocation results; selecting a mechanism does not authorize execution or imply goal acceptance.
- Export selected existing mechanisms with their plan context and evidence without creating or invoking them or claiming validation in the receiving environment.
- Define qualitative occasional (🔹) and recurring (♾️) stage types independently of automation; either type may repeat under approved return conditions.
- Remove the obsolete plan-frequency mini-idea and preserve the boundary against additional automatic-invocation journals or statistics.

### 0.0.22-rc — 2026-11-16

- List selected manual and automatic realizations for sharing in goal artifacts.
- Prepare exports from the current plan and selected sharing realizations through the Double exchange workflow.
- Record stage and validation commands with their observed output and exit status.

### 0.0.21-rc — 2026-11-10

- Record stage and validation commands with their observed output and exit status.
- Preserve failed attempts and corrections; link large output files stored in the realization directory.

### 0.0.20-rc — 2026-11-09

- Continue compatible plan evolution within the existing realization and preserve unaffected stage results.
- Track stage dependencies, partial progress and repeated passages without losing earlier evidence.
- Mark dependent stages for review when an upstream result changes.
- Check sharing materials for personal data and ask how to handle findings before committing.

### 0.0.19-rc — 2026-11-09

- Describe each stage's purpose and intended result directly below its heading.
- Derive stage-record filenames from stage names without exposing slugs in plans.
- Preserve existing stage-record filenames and links when stage names change.

### 0.0.18-rc — 2026-11-04

- Load applicable project and group knowledge from three directory levels.
- Prefer the nearest usable whole knowledge item and silently skip unusable rules.
- Keep release version checks strict and reproducible.

### 0.0.17-rc — 2026-11-03

- Structure plan conditions and stage actions as sections and lists.
- Link new realizations to the approved main plan without creating a local copy.
- Preserve previous realization plans before structural changes when requested, or offer their deletion with separate consent.
- Keep captured stage conditions and evidence available for validation after plan edits.

### 0.0.15-rc — 2026-10-29

- Load project-owned common and Machine of Goals rules and honor configured catalog settings.
- Recognize project-level facts, versions and history as project context under `.double-rules/`.
- Prefer project-defined version knowledge and retain the historical knowledge path as the default.
- Separate the editable plan from the immutable execution plan; freeze approved content only when execution is authorized to start.
- Give every plan one contextual, human-readable word ID and matching root anchor, preserving them across revisions and frozen copies.
- Use `plan.md` for ordinary plans, `plan-<id>.md` for independent parallel variants and `plan<owner_id>.md` for author variants.
- Track logical branches and `plan-revision` independently of execution versions and selectable paths.
- Review linked plan contents while retaining checksums as internal integrity evidence; require renewed review after edits.
- Keep execution facts, progress and evidence in realizations and stage records; leave editable and frozen plans free of progress.
- Display realization stage states as emoji with a legend and mark completion only after required results are verified and accepted.
- Resume existing realizations without repeating completed actions; require an authorized successor when approved execution obligations change.
- Let collapsed skills and automated actions produce their native outputs without extra Machine of Goals execution records.
- Remove obsolete execution-record contracts and align planning, realization, validation and exchange guidance.

### 0.0.14-rc — 2026-10-22

- Connect plan models, realizations and stage records to the manual and interactive workflow.
- Require explicit selection and execution authorization, input checks before actions and output checks before completion.
- Prefer documentary evidence and identify any accepted user-statement fallback.
- Stop execution against edited models, check inherited results for applicability and distinguish pending actions from results awaiting verification on resume.

### 0.0.12-rc — 2026-10-21

- Align the idea, concepts, principles and version knowledge with interchangeable goals and subgoals, preserving the existing operating contract.

### 0.0.11-rc — 2026-10-21

- Add interactive handoffs after workflow steps and plan stages, with linked results and eligible next actions.
- Require continuation consent unless already authorized, preserving mandatory validation, selection and stop points.

### 0.0.10-rc — 2026-10-14

- Use permitted structured choices and require explicit responses before dependent actions.
- Preserve stage contracts and immutable revision boundaries when execution obligations change.
- Record useful successful commands with their context, observed results and replay constraints.
- Validate command evidence and preserve historical execution baselines during continuation.

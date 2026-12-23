---
id: double-style-integration-path-options
kind: path-options
status: stable
template-id: path-options-template
project-id: double
produced-by: machine-of-goals/path-discovery-agent
double-repository: https://github.com/densclub-rs/double
project-repository: https://github.com/densclub-rs/double
interaction-language: ru
artifact-language: en
goal-id: double-style-integration
goal-artifact: ./double-style-integration.md
parent-goal-id: null
derived-from:
  - ./double-style-integration.md
---

# Path Options: Consistent Style Selection Across Double

## 1. Source Goal

[Consistent Style Selection Across Double](./double-style-integration.md) extends project-level selection with one explicit plan choice. That choice overrides role preferences within the plan. Execution permissions remain independent.

## 2. Discovery Scope

Research, 2026-12-19. Reviewed the [six source areas](./double-style-integration.md#8.%20Resources), the shared protocol, installed and source inventories, and the Obsidian example. This is a static contract review. The proposed behavior has not run in an agent session.

| Area | Finding | Integration check |
| --- | --- | --- |
| Double Software Project | The architectural overview does not explain style resolution. | Link the shared decision from the overview; keep precedence defined in Double Styles. |
| Double Styles | Rules currently select a single replacement. Free-form Markdown is valid. | Require identity fields for new styles. Discover styles by intended machine; selection must be explicit. |
| Double Agent | The workflow describes style development and connection; the defining idea lacks the handoff rule. | Direct and routed entry into the same plan must resolve the same style. |
| Machine of Ideas | Uses the shared protocol; no plan-specific selection is needed for idea capture. | A linked plan must not change the style of an independent idea task. |
| Machine of Knowledge | Rules store a catalog-relative path scoped to project, machine or role. | A plan choice must leave the rule unchanged. Returning to independent knowledge work must restore rule selection. |
| Machine of Goals | Manual execution currently creates a record. The existing record-free option applies to collapsed skills and actions. | Support an explicitly selected manual run without a journal, preserve approvals and verify outputs directly. Keep documented runs and historical evidence intact. |

All four primary workflows contain identical Style Application Protocol text. The source manifest is 0.1.1; the installed official inventory is 0.1.0. A personal copy under `custom/` cannot prove the official path resolves. The style suite passed 40 checks and failed one status assertion. The goals suite passed 47 and failed six checks involving maturity and review wording. Reconcile each expectation with its contract before treating these suites as acceptance evidence.

## 3. Path Options

### Shared protocol first

- Path id: `shared`; type: direct; lifecycle: included-in-plan; plan element: [Shared integration plan](./plan.md).
- Align the six ideas, concepts and principles around one decision. Extend the existing protocol in all four workflows and keep the parity test. Use optional `machines` and `description` in style files for suggestions. Resolve by unique ID across official and personal files. Preserve explicit loading of legacy Markdown.
- Give `plan-model` an optional `style` ID, for example `precise-repr-plan`. Scope its interpretation to plans; existing `style: double` labels on operating documents remain classification. Reuse the existing warning and default fallback for unavailable files. Do not persist fallback over the owner's choice.
- Test selection across role changes, independent tasks, plan switches and export/import. Separately extend manual execution and validation in Goals. Exercise the [graph filter](../double-obsidian/plan.md#S01.3:%20Filter%20and%20Color%20the%20Graph) in a disposable vault, preserving the palette and leaving the source vault untouched.
- Requires coordinated contract, library and test changes. Main risk: older installations lack the selected file. Verify installation before migration. Medium cost, high value. Recommendation: include in plan.

### Isolated prototype first

- Path id: `prototype`; type: exploratory; lifecycle: discovered; plan element: none.
- Use disposable plans, a sample role rule and a mock catalog to test precedence, legacy files and unavailable styles before changing any workflow. Reuse the test fixtures during integration.
- Low initial cost. The prototype cannot validate actual routing or manual execution. Additional integration work remains. Recommendation: keep as an alternative.

## 4. Comparison

| Path | Fit | Cost | Risk | Uncertainty | Expected value | Recommendation |
| --- | --- | --- | --- | --- | --- | --- |
| [Shared](#Shared%20protocol%20first) | High | Medium | Medium | Medium | High | Include in plan |
| [Prototype](#Isolated%20prototype%20first) | Partial | Low initially | Low | High for runtime behavior | Medium | Alternative |

## 5. Rejected or Deferred Paths

A separate Goals style registry would duplicate the shared catalog. Automatically suppressing execution records based on a style would allow a preference to change workflow obligations.

## 6. Open Questions

None blocking plan synthesis.

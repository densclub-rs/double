---
id: double-style-integration
kind: goal-artifact
status: stable
template-id: goal-template
project-id: double
produced-by: machine-of-goals/goal-formulation-agent
double-repository: https://github.com/densclub-rs/double
project-repository: https://github.com/densclub-rs/double
owner-id: densclub-rs
interaction-language: ru
artifact-language: en
derived-from:
  - double-styles
  - user-request-2026-12-19-double-style-integration
---

# Goal: Consistent Style Selection Across Double

## 1. Summary

The [Double Styles idea](../../ideas/double-styles/double-styles.md) inspired this goal. A contributor can discover styles suited to a task, select one for a plan and resume work with the same choice across Double agents. Each agent can explain which style applies and why.

## 2. Subject of the Goal

Contributors working with Double Agent and the Machines of Ideas, Goals and Knowledge in the same project.

## 3. Motivation

In [Double in Obsidian](../double-obsidian/double-obsidian.md), the owner wants an agent to restore a baseline graph filter after a temporary search. The plan supplies the expected filter and a check. Another agent should be able to repeat that check without the original conversation or a log of earlier runs.

## 4. Current State

The four workflows now specify selection by ID. The [style library](../../styles/manifest.json) identifies [Precise Reproducible Plan](../../styles/precise-reproducible-plan.md) as `precise-repr-plan`. All four Obsidian plans resolve to that installed style in the local catalog check. On 2026-12-20 the owner confirmed the style check in a fresh OpenCode session. The owner limited that live check to OpenCode; no Codex or rendered graph result is claimed.

The 2026-12-19 realization recorded S01–S04 as complete: cross-module design and links, official-style installation and personal-name preservation, protocol parity and archive round trips, and the manual-without-a-journal contract. It recorded 26 release/library tests, 62 protocol/exchange tests, and 142 combined style/Goals/exchange checks passing. S05 verified temporary-search detection without writes, restoration of only `search`, an idempotent second restore, and unchanged source/rule hashes. The Obsidian CLI query returned 85 expected matches and excluded 9 service-directory matches. Independent OpenCode/Codex sessions and rendered-graph behavior remain unverified; the owner deferred those checks. The realization was paused at S05 and overall goal acceptance remains open. The release suite reported 147 passes and one candidate-specific skip because no tag was selected.

The owner requested removal of an identical personal copy after byte comparison confirmed equality; support for independently named custom styles remains.

## 5. Target State

Double Agent and all three machines use the same rules to discover applicable styles, resolve a selection and explain fallback. The Machine of Goals offers relevant styles when planning and retains the owner's choice with that plan. A contributor can validate or restore a target from its goal and plan alone when the workflow permits execution without a separate record.

## 6. Success Criteria

- The six ideas listed below, their concepts and principles, and the corresponding operating contracts agree on what a style can recommend and what a machine must enforce.
- The Machine of Goals offers Precise Reproducible Plan for a suitable plan. A machine outside its declared scope does not suggest it. Existing styles without metadata still load through legacy paths. New selections use unique IDs across both catalogs.
- Reopening the selected plan through Double Agent or directly through the Machine of Goals yields the same single style. A second plan without that selection retains its applicable default. An unavailable style produces a visible fallback.
- In the [graph setup stage](../double-obsidian/plan.md#S01.3:%20Filter%20and%20Color%20the%20Graph), validation detects a temporary search without editing it. An authorized restore changes only the search field. A second validation confirms the baseline without requiring `_realizations/`.
- A documented manual run still supports its existing history and checks. Missing evidence never counts as a successful check in either case.

## 7. Constraints

Apply one style at a time without inheritance. A style cannot authorize an action, waive approval or change mandatory evidence requirements. The Machine of Goals owns the decision rules for optional execution records.

The owner chose plan precedence on 2026-12-19. An explicit plan selection takes precedence over a project role's style while working on that plan. Recompute the selection when leaving or switching plans. Mandatory role obligations always apply.

## 8. Resources

Review the ideas, concepts and principles of [Double Software Project](../../ideas/double-software-project/double-software-project.md), [Double Styles](../../ideas/double-styles/double-styles.md), [Double Agent](../../ideas/double-agent/double-agent.md), [Machine of Ideas](../../ideas/machine-of-ideas/machine-of-ideas.md), [Machine of Goals](../../ideas/machine-of-goals/machine-of-goals.md) and [Machine of Knowledge](../../ideas/machine-of-knowledge/machine-of-knowledge.md) together.

## 9. Open Questions

None.

## 10. Boundaries / Non-Goals

The first artifact-specific selection applies to plans. This goal does not require migrating every existing artifact, deleting past realizations or making the Obsidian example the default for every project.

## 11. Goals Artifacts

[Integration options and contract review](./path-options.md)

| Branch | Review revision | Plan |
| --- | --- | --- |
| shared | 3 | [Integrate style selection across Double](./plan.md) |

[Double in Obsidian](../double-obsidian/double-obsidian.md) is an existing validation example and remains an independent goal.

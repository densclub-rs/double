---
id: double-documentation
kind: idea-artifact
status: release-candidate
project-id: double
produced-by: machine-of-ideas/idea-capture-agent
double-repository: https://github.com/densclub-rs/double
owner-id: densclub-rs
project-repository: https://github.com/densclub-rs/double
interaction-language: ru
artifact-language: en
derived-from:
  - machine-of-goals
  - user-request-2026-11-26-documentation-integration
  - user-clarification-2026-11-26-documentation-workflow-scope
  - user-request-2026-11-26-convert-documentation-integration-to-idea
  - user-clarification-2026-11-27-double-artifacts-in-existing-documentation
  - user-correction-2026-11-27-preserve-and-reuse-documentation-workflows
---

<a id="double-documentation"></a>

# Double Documentation

## 1. Summary

How can we work with notes, documents and so on? There are many ways to do it, many frameworks and many, many approaches. It is not necessary to describe them all, but... is there a more or less common way to describe a workflow that goes beyond existing documentation processes or maybe even forms their basis?

Are we able to adopt Double's machines to help somebody organize and maintain their docs? Can we help people describe how they work with documents, identify the parts of that practice that carry across projects, and preserve them in a form someone can use again?

The starting point is a person's actual work with notes or documentation, or their intention to work with documentation in a well understandable way.

## 2. Context / Origin

Maybe we keep our notes in a personal information manager. Maybe we look after the docs for a piece of software. Double's machines produce documents too. After a while we get into a rhythm. Something happens and we think, "I should write that down." Sometimes we start a new note. Other times we go back to one we wrote months ago. How do we make that choice? Would someone working on a different project recognize it?

## 3. Problem / Motivation

Suppose we open an old note and find a line we added about when a certain trick works. What happened that made us go back and add that line? How did we decide it was enough? It all made sense at the time, but a few months later even the person who wrote it might have trouble remembering.

Then we start another project and run into much the same thing. Could we use Double to keep track of how we worked through it the first time? Which parts of that way of working would help us here?

Each Double machine follows its own workflow, so there's an order to the artifacts it produces. How could that fit into the way each of us already works? If adding one line to an old note starts to feel like filling out a form, we've made a simple job harder. Ideally, the two ways of working would grow together. We could keep our docs in a way that feels easier to us and, most importantly, hand the routine quality checks over to the "AI robots". When we change that line, they could check whether the example just below it still holds.

## 4. Raw Description

Follow a particular piece of work from its trigger to its outcome. Ask the author to walk through the choices that mattered. Record what they noticed, what they did next, and what would have led them to take a different course. Keep a concrete example alongside the account so another person can interpret it.

Compare that account with work in another project. A shared decision is a candidate for reuse when its purpose is recognizable in both settings. Describe the circumstances in which it applies and leave room for each project to choose its own tools, roles and checks. Use Double to keep this workflow description, apply it to a fresh task, and refine it in light of what happens.

## 5. Key Elements

- An observed task with a recognizable beginning and outcome.
- A reusable account of the decisions, their conditions and the reasons behind them.
- Local choices made by the project applying the workflow.
- Experience from a second application that can confirm or narrow the scope of a shared step.

## 6. Assumptions

Different practices may share small sequences of decisions. A useful common part might cover only one task, such as correcting guidance after discovering an exception. Other tasks may call for different workflows.

## 7. Examples / Scenarios

Suppose someone tries a familiar procedure and discovers it works only under certain conditions. In their personal notes, they find the entry they relied on, add the missing condition, and read it back to see whether it would guide them correctly next time. Double can help capture the reasoning behind that sequence, including why they revised the original entry.

In another project, a maintainer discovers that a setup instruction works only for one supported version. They try the saved workflow on the contributor guide. The same decisions apply: identify the guidance someone relies on, establish when it holds, and check whether the revision helps the next reader choose correctly. Here the check might involve a contributor following the revised instructions. The notebook author could carry out the check alone.

If the second project already has accurate guidance but readers keep landing on an obsolete page, the trial reveals a limit. Finding which guidance people actually reach transfers to this case. Rewriting the accurate instructions would solve a different problem.

## 8. Signals of Value

- Someone can use the saved account to recognize when a workflow applies and explain a decision it helps them make.
- A second project can carry out a comparable task with its own documents, roles and tools.
- After the trial, the participants can identify a decision they reused, a choice they made locally, and any condition missing from the original description.

## 9. Open Questions

Which real task should supply the first observation, and which second project has a comparable task on which to try the resulting description?

## 10. Boundaries / Non-Goals

The idea covers observing, describing and reapplying a way of working. The choice of a Double representation and the degree of automation belong to later goal development.

## 11. Related Ideas

The [Machine of Goals](../machine-of-goals/machine-of-goals.md#adoption-in-an-existing-project) describes how a project can introduce the machine through a task it already performs. Here the task is a documentation decision. A note and a contributor guide can both need a correction, and each author needs a way to tell whether the intended reader can now act on the guidance.

## 12. Notes

The scenarios illustrate how to examine transfer. Evidence of reuse would come from an actual second application.

## 13. Development Artifacts

### 13.1 Concepts

[Concepts](./double-documentation-concepts.md)

| Concept | Summary |
| --- | --- |
| [Observed documentation practice](./double-documentation-concepts.md#concept-observed-practice) | How a person actually handles a particular document task, including the choices the finished document leaves invisible. |
| [Reusable workflow description](./double-documentation-concepts.md#concept-workflow-description) | A saved account of when a practice applies, the decisions that shape it and how to recognize its outcome. |
| [Local adaptation](./double-documentation-concepts.md#concept-local-adaptation) | A choice a receiving project makes to carry out a shared decision under its own conditions. |
| [Transfer trial](./double-documentation-concepts.md#concept-transfer-trial) | An attempt to use a saved workflow on a comparable task in another project. |

### 13.2 Principles

[Principles](./double-documentation-principles.md)

| Principle | Statement | Related Concepts |
| --- | --- | --- |
| [Capture the decisions behind the document](./double-documentation-principles.md#principle-capture-decisions) | Describe what prompted the work, why the author chose a course of action and how they judged the result. | [Observed documentation practice](./double-documentation-concepts.md#concept-observed-practice), [Reusable workflow description](./double-documentation-concepts.md#concept-workflow-description) |
| [Preserve the purpose of a shared step](./double-documentation-principles.md#principle-preserve-purpose) | State what a step accomplishes and let each project choose how to accomplish it. | [Reusable workflow description](./double-documentation-concepts.md#concept-workflow-description), [Local adaptation](./double-documentation-concepts.md#concept-local-adaptation) |
| [Test reuse on another project’s work](./double-documentation-principles.md#principle-test-reuse) | Try the saved workflow on a fresh task and revise its scope wherever the decisions cease to fit. | [Reusable workflow description](./double-documentation-concepts.md#concept-workflow-description), [Local adaptation](./double-documentation-concepts.md#concept-local-adaptation), [Transfer trial](./double-documentation-concepts.md#concept-transfer-trial) |

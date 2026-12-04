---
id: double-documentation-principles
kind: principle-artifact
mindmap-plugin: basic
produced-by: machine-of-ideas/principle-synthesis-agent
project-id: double
owner-id: densclub-rs
double-repository: https://github.com/densclub-rs/double
project-repository: https://github.com/densclub-rs/double
interaction-language: ru
artifact-language: en
publication-path: ideas/double-documentation/double-documentation-principles.md
derived-from:
  - machine-of-goals
  - double-documentation
  - double-documentation-concepts
---

# Double Documentation: Principles

Idea: [Double Documentation](./double-documentation.md#double-documentation)

## 1. Principle Synthesis Summary

These principles guide the move from observing one practice to testing what another project can use.

## 2. Working Definition of Principle

A principle guides a recurring decision about how to capture, describe or test a practice.

## 3. Core Principles

<a id="principle-capture-decisions"></a>

### principle-capture-decisions: Capture the decisions behind the document

#### Statement

Describe what prompted the work, why the author chose a course of action and how they judged the result.

#### Derived From

[Observed documentation practice](./double-documentation-concepts.md#concept-observed-practice), [Reusable workflow description](./double-documentation-concepts.md#concept-workflow-description).

#### Rationale

A finished note can hide the discovery that made its revision necessary. This applies [Preserve Execution as Evidence and Documentation](../machine-of-goals/machine-of-goals-principles.md#principle-preserve-documented-execution) to the author’s decision to revise a document.

#### Implications Without Implementation

Ask the author to reconstruct one actual correction, including what they checked before stopping.

#### Boundaries

The level of detail can vary with the difficulty of the decision.

#### Anti-Patterns

Saving a polished example as the only account of the practice.

#### Questions

None recorded.

<a id="principle-preserve-purpose"></a>

### principle-preserve-purpose: Preserve the purpose of a shared step

#### Statement

State what a step accomplishes and let each project choose how to accomplish it.

#### Derived From

[Reusable workflow description](./double-documentation-concepts.md#concept-workflow-description), [Local adaptation](./double-documentation-concepts.md#concept-local-adaptation).

#### Rationale

Rereading a note and testing setup instructions can both establish whether the intended reader has enough guidance. Both checks serve the expected output of a stage in the [Plan as an Understandable Transition Graph](../machine-of-goals/machine-of-goals-principles.md#principle-plan-as-an-understandable-transition-graph).

#### Implications Without Implementation

A receiving project should be able to name its own check and explain what that check establishes.

#### Boundaries

A local condition that affects correctness belongs in the description of when the step applies.

#### Anti-Patterns

Making peer review mandatory because one team uses it.

#### Questions

None recorded.

<a id="principle-test-reuse"></a>

### principle-test-reuse: Test reuse on another project’s work

#### Statement

Try the saved workflow on a fresh task and revise its scope wherever the decisions cease to fit.

#### Derived From

[Reusable workflow description](./double-documentation-concepts.md#concept-workflow-description), [Local adaptation](./double-documentation-concepts.md#concept-local-adaptation), [Transfer trial](./double-documentation-concepts.md#concept-transfer-trial).

#### Rationale

An obsolete page can send readers astray even when the current instructions are accurate. This is an instance of [Use Divergence to Refine Shared Models](../machine-of-goals/machine-of-goals-principles.md#principle-use-divergence-to-refine-shared-models). The second project reveals when the task is to help readers find the current page.

#### Implications Without Implementation

Record which part helped, where the trial diverged and what a future user should look for before proceeding.

#### Boundaries

A successful trial supports reuse under the conditions examined.

#### Anti-Patterns

Declaring a procedure universal after documenting one successful case.

#### Questions

None recorded.

## 4. Trade-offs and Tensions

A detailed walkthrough can explain an unfamiliar decision but obscure which actions depend on the source project. Keeping a concrete example alongside a shorter account of the decisions gives the receiving project both context and room to adapt.

## 5. Candidate Inputs for Future Stages

A first goal could capture a documented practice from one project. A subsequent goal could try that description in a second project and use the observed differences to refine it. The choice of projects remains open in the root idea.

## 6. Rejected or Deferred Candidate Principles

A fixed sequence for every kind of documentation would require evidence across a much wider range of tasks.

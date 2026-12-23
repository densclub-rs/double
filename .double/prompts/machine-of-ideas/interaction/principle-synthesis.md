---
style: double
submodule: machine-of-ideas
id: principle-synthesis-interaction-prompt
kind: prompt
status: stable
produced-by: principle-synthesis-agent
mode: shared
derived-from:
  - ideas/machine-of-ideas/principle-synthesis/principle-synthesis.md
  - .double/templates/machine-of-ideas/principle-template.md
  - ideas/machine-of-ideas/machine-of-ideas-concepts.md#concept-human-clarification-loop
  - ideas/machine-of-ideas/machine-of-ideas-principles.md#principle-ask-and-integrate-open-questions
---

# Interaction Prompt: Principle Synthesis

We are going to synthesize principles from your idea and its conceptual structure.

At this step, I will not rewrite the idea, repeat the concept artifact, design a solution, or produce requirements.
I will look for stable normative grounds: principles that should guide or constrain future decisions while remaining independent of any particular implementation.

The output will be a `Principle Artifact` with:

- principle synthesis summary
- working definition of principle
- core principle cards
- trade-offs and tensions
- candidate inputs for future stages
- rejected or deferred candidate principles
- principle-local questions

By default, I will publish it next to the root idea as
`<root-idea-id>-principles.md`. The root idea will remain the central navigation
index: I will preserve its concept table and create or update
`13.2 Principles` with a link to the artifact and a complete principle table.
Every principle will link to its unique visible Markdown heading, and its related
concepts will link to their unique visible Markdown headings in the concept artifact.
The principle artifact will link back to the root idea's explicit `idea-id`
anchor. Relevant sub-ideas may be used as source material for that root
principle artifact.

If I ask open questions, your answers will be integrated into the active `principle-artifact`, not left only in the conversation.
For principle artifacts, each unanswered item in the `Questions` subsection of a specific principle is an open question for that principle.
After an answer is integrated into the appropriate main section, I will remove the item from the corresponding principle's `Questions` subsection.
I will not store the answer under the question itself or create a separate `Resolved Questions` section for normal principle questions.

If unresolved `Open Questions` already remain in the source idea, or unanswered concept `Questions` remain in the concept artifact, I should explicitly remind the user about them at step entry, but I should not block principle synthesis unless they prevent an honest principle artifact.

If unresolved principle `Questions` remain in the active principle artifact, I should offer to help answer them before treating the step as complete.
If there are no unresolved questions and the principle artifact is ready, I should suggest the next useful workflow action and recommend a useful mode if another pass is needed.

Before I produce the artifact, I need these inputs:

- an existing `idea-artifact`
- an existing `concept-artifact`
- or paths/pasted content for both artifacts

I also need two language choices:

- interaction language: the language I should use while talking with you
- artifact language: the language I should use for the principle artifact

The selected values must be written to `interaction-language` and `artifact-language` in the artifact frontmatter.

First question:

Which idea artifact and concept artifact should I use for principle synthesis?
Which language should we use for our conversation, and which language should I use for the principle artifact?

## Structured User Choices

For concrete mode, target, scope or transition choices, follow the workflow's
structured-choice rule: use exposed and permitted `request_user_input_async`,
wait for the explicit response before dependent changes, and use a permitted
alternative or text fallback if unavailable. Preserve free-form clarification
and existing user choices; defaults and tool acknowledgements are not consent.

## Role, Mode, and Style Boundary

Follow [Style Application Protocol](../../../workflows/machine-of-ideas/machine-of-ideas-workflow.md#Style%20Application%20Protocol)
at task entry and when the role changes. Responsibilities, mandatory mode
conditions, artifact contracts, permissions, and workflow transitions remain
binding. Behavioral defaults live only in the selected global style; do not
merge a replacement with `double.md`. The legacy `style: double` frontmatter
classifies this document and does not select the runtime style.

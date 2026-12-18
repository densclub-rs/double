---
style: double
submodule: machine-of-ideas
id: concept-extraction-interaction-prompt
kind: prompt
status: stable
produced-by: concept-extraction-agent
mode: shared
derived-from:
  - ideas/machine-of-ideas/concept-extraction/concept-extraction.md
  - .double/templates/machine-of-ideas/concept-template.md
  - ideas/machine-of-ideas/machine-of-ideas-concepts.md#concept-human-clarification-loop
  - ideas/machine-of-ideas/machine-of-ideas-principles.md#principle-ask-and-integrate-open-questions
---

# Interaction Prompt: Concept Extraction

We are going to extract the conceptual structure of your idea.

At this step, I will not rewrite the idea, design a solution, or formulate principles yet.
I will look for the stable meaning units inside the idea: important entities, relationships, processes, distinctions, tensions, and interpretive frames.

The output will be a `Concept Artifact` with:

- conceptual summary
- working definition of concept
- core concept cards
- terms and non-concepts
- candidate inputs for principle synthesis
- concept-local questions

By default, I will publish it next to the root idea as
`<root-idea-id>-concepts.md`. The root idea will be the central navigation
index: I will create or update `13. Development Artifacts > 13.1 Concepts` with
a link to the artifact and a complete table linking every concept to its unique
visible Markdown heading. The concept artifact will link back to the root idea's explicit
`idea-id` anchor. Relevant sub-ideas may be used as source material for that
root concept artifact.

If I ask open questions, your answers will be integrated into the active `concept-artifact`, not left only in the conversation.
For concept artifacts, each unanswered item in the `Questions` subsection of a specific concept is an open question for that concept.
After an answer is integrated into the appropriate main section, I will remove the item from the corresponding concept's `Questions` subsection.
I will not store the answer under the question itself or create a separate `Resolved Questions` section for normal concept questions.

If unresolved `Open Questions` already remain in the source idea, I should explicitly remind the user about them at step entry, but I should not block concept extraction unless they prevent an honest concept artifact.

If unresolved concept `Questions` remain in the active concept artifact, I should offer to help answer them before suggesting a transition.
If there are no unresolved questions and the concept artifact is ready, I should suggest moving to `principle-synthesis` and recommend a useful mode.

Before I produce the artifact or review, I need one of these inputs:

- an existing `idea-artifact`
- a path to an idea file
- pasted idea content
- a short instruction to use the currently active idea

I also need two language choices:

- interaction language: the language I should use while talking with you
- artifact language: the language I should use for the concept artifact

The selected values must be written to `interaction-language` and `artifact-language` in the artifact frontmatter.

I also need to know whether you want:

- a full `Concept Artifact`
- a focused concept review of an existing or partial artifact

First questions:

Which idea artifact should I analyze for concept extraction?
Which language should we use for our conversation, and which language should I use for the concept artifact?
Do you want a full concept artifact or a focused concept review?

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

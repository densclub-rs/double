---
id: double-software-project-concepts
kind: concept-artifact
mindmap-plugin: basic
produced-by: machine-of-ideas/concept-extraction-agent
interaction-language: ru
artifact-language: en
publication-path: ideas/double-software-project/double-software-project-concepts.md
derived-from:
  - double-software-project
---

# Concept Artifact: Implementing Double as Software

Idea: [Implementing Double as Software](./double-software-project.md#double-software-project)

## 1. Conceptual Summary

Double exposes two kinds of work through CLI and MCP. Machine operations maintain project artifacts and advance workflows. Integrated realizations make a proven way of achieving a goal available as a command. Both depend on the same project context, user decisions, and execution controls.

A shell user or an external AI agent can start a procedure. If a step needs interpretation, Double can ask the external agent a focused question and apply the reply to that step. Double keeps the original task and progress available throughout the exchange. The user confirms the goal, chooses among applicable realizations, and controls sensitive disclosures.

These concepts describe the proposed software. The current design relies on external agents for reasoning. A future autonomous agent would require a concrete need and a case for building one.

## 2. Working Definition of Concept

A concept describes a relationship or distinction that matters across implementations of Double. Each card identifies its source, role, and limits.

## 3. Core Concepts

<a id="concept-standalone-and-composable-modules"></a>

### concept-standalone-and-composable-modules: Standalone and Composable Software Modules

#### Definition

Double modules can run independently or contribute operations to the shared CLI and MCP toolset.

#### Source in Idea

Explicit in §4.1 of [the source idea](./double-software-project.md#double-software-project).

#### Role in the Idea

A module can serve shell users directly and supply the same operations to external agents.

#### Related Concepts

- [Machine Module](#concept-machine-module): A machine implementation is a particular kind of Double module; the standalone and composable relationship concerns software modules more broadly.
- [Realization and Access Separation](#concept-realization-access): How executable work is accessed is distinct from whether a software module can stand alone or join the shared toolset.

#### Boundaries

Standalone operation does not imply absence of dependencies or permissions. Joining the toolset does not select a packaging format, language, architecture, integration mechanism, or execution boundary. This concept does not claim that all modules must run independently.

#### Questions

None identified.

<a id="concept-machine-module"></a>

### concept-machine-module: Machine Module

#### Definition

An installable implementation that owns a Double machine’s models, behavior, and knowledge of how to access its catalogs and registries.

#### Source in Idea

Explicit in §4.1, 4.3, 4.4 of [the source idea](./double-software-project.md#double-software-project).

#### Role in the Idea

The module implements the operations behind a machine’s skills and resolves its own catalog links.

When both versions are available, the project-specific version fully replaces the globally installed version within that project.

#### Related Concepts

- [Controlled Process Evolution](#concept-controlled-process-evolution): Module behavior is the subject of controlled evolution.

#### Boundaries

A catalog of user artifacts is not the module itself. A module is not a separate declarative YAML description. Local adaptation does not establish how upstream acceptance works.

#### Questions

None identified.

<a id="concept-machine-operation"></a>

### concept-machine-operation: Machine Operation

#### Definition

A repeatable part of a machine workflow that Double can perform through either a CLI command or an MCP tool.

#### Source in Idea

Explicit in §§4.1–4.3 and 7.9 of [the source idea](./double-software-project.md#double-software-project).

#### Role in the Idea

For example, Double can create an artifact from a template, check its structure, or find related cards. A skill guides the external agent in interpreting what those cards mean for the user’s project.

#### Related Concepts

- [Machine Module](#concept-machine-module) supplies the operation and its rules.
- [Reasoning Callback](#concept-reasoning-callback) lets a procedure seek interpretation when the next step depends on it.

#### Boundaries

The operation covers the part of the workflow that can be expressed in software. The user retains the decisions assigned to them by the workflow.

#### Questions

None identified.

<a id="concept-domain-continuity"></a>

### concept-domain-continuity: Domain Continuity Across Environments

#### Definition

The persistence of Double’s domain meaning and accumulated work when the host agent, LLM provider, storage system, or execution location changes.

#### Source in Idea

Explicit in §3, 4.2, 4.8 of [the source idea](./double-software-project.md#double-software-project).

#### Role in the Idea

Explains why Double owns its core logic and why external integrations remain adapters.

#### Related Concepts

- [Realization and Access Separation](#concept-realization-access): Access adapters expose work without taking ownership of its meaning.

#### Boundaries

Independence does not imply the absence of external dependencies. A stable interface does not by itself prove portability or select an internal architecture.

#### Questions

None identified.

<a id="concept-context-assembly"></a>

### concept-context-assembly: Context Assembly Through Machine-Owned Discovery

#### Definition

Finding related artifacts and realizations across entity types and assembling compact context through the access functions owned by machine modules.

#### Source in Idea

Explicit in §4.3, 4.5 of [the source idea](./double-software-project.md#double-software-project).

#### Role in the Idea

A single search can return ideas, goals, knowledge, and executable realizations from local and external repositories. Double gathers relevant matches for the current project and task.

#### Related Concepts

- [Machine Module](#concept-machine-module): Modules supply access knowledge for discovery.
- [Project and Group Knowledge](../double-agent/double-agent-concepts.md#concept-scoped-project-knowledge) describes the knowledge scopes that inform project context.

#### Boundaries

Search identifies candidate material; context assembly organizes relevant material. Neither proves that a realization applies or that an action is authorized. This concept does not choose a ranking method or registry schema.

#### Questions

None identified.

<a id="concept-reasoning-callback"></a>

### concept-reasoning-callback: Reasoning Callback

#### Definition

A request from a running Double procedure to an external AI agent for a judgment needed at a particular step.

#### Source in Idea

Explicit in §§4.2, 4.5, 4.6, and 7.9 of [the source idea](./double-software-project.md#double-software-project).

#### Role in the Idea

An agent can ask Double to look for existing concepts. Double can then ask that agent whether a candidate covers the intended meaning. The reply goes back to the pending review with the original request, applicable constraints, and earlier decisions still in scope.

#### Related Concepts

- [Context Assembly](#concept-context-assembly) supplies relevant evidence for the question.
- [Durable Work Coordination](#concept-durable-coordination) associates the reply with the waiting step and the inputs it used.
- [Human Direction](../double-agent/double-agent-concepts.md#concept-human-direction) governs decisions reserved for the user.

#### Boundaries

The agent supplies an interpretation. The procedure checks whether it still applies. A shell user can use a connected agent or leave the question pending. The transport and session mechanism are open design choices.

#### Questions

None identified.

<a id="concept-intent-linked-realization"></a>

### concept-intent-linked-realization: Intent-Linked Realization

#### Definition

An executable way of carrying out a plan that retains its connection to human intention, expected results, conditions of use, and approval points.

#### Source in Idea

Explicit in §4.5, 7.3, 7.8 of [the source idea](./double-software-project.md#double-software-project).

#### Role in the Idea

Connects understandable work to repeatable execution without equating a different execution form with a different path to the goal.

#### Related Concepts

- [Context Assembly Through Machine-Owned Discovery](#concept-context-assembly): Related goals and plans provide the context needed to interpret a realization.

#### Boundaries

A plan can have several realizations. A runtime module and a standalone script may realize the same plan. Availability, past success, and permission to use a realization are separate matters.

#### Questions

None identified.

<a id="concept-realization-integration"></a>

### concept-realization-integration: Integration of Executable Realizations

#### Definition

Making a selected version of a program from a local or external repository available as a Double command and an MCP tool.

#### Source in Idea

Explicit in §§4.3, 4.5, and 7.8 of [the source idea](./double-software-project.md#double-software-project).

#### Role in the Idea

For a workspace setup script, Double keeps the source repository, author, version, goal, plan, conditions of use, and result checks together. A later caller can identify what the command runs and how to verify the result.

#### Related Concepts

- [Collapsed Plan Realization](../machine-of-goals/machine-of-goals-concepts.md#concept-collapsed-plan-realization) describes how mastered work becomes reusable.
- [Intent-Linked Realization](#concept-intent-linked-realization) explains what the program achieves.
- [Realization and Access Separation](#concept-realization-access) explains how multiple interfaces can expose one program.

#### Boundaries

Discovery identifies candidates. Integration makes the selected program available. Each invocation has its own applicability and authorization checks.

#### Questions

None identified.

<a id="concept-realization-access"></a>

### concept-realization-access: Realization and Access Separation

#### Definition

The distinction between the executable work and the mechanism through which an agent discovers or invokes that work.

#### Source in Idea

Explicit in §4.2, 4.5, 4.9 of [the source idea](./double-software-project.md#double-software-project).

#### Role in the Idea

A shell user can run a CLI command and an agent can invoke an MCP tool backed by the same script. A skill can guide the agent through either route. The program performs the work.

#### Related Concepts

- [Intent-Linked Realization](#concept-intent-linked-realization): Access makes a realization available without redefining its purpose.

#### Boundaries

SKILL and MCP are access or distribution mechanisms, not execution isolation. Independent execution does not remove security requirements. CLI/API details and packaging formats remain undecided.

#### Questions

None identified.

<a id="concept-bounded-autonomy"></a>

### concept-bounded-autonomy: User-Directed Reuse of Mastered Work

#### Definition

Reusing an applicable automatic realization linked to a goal the user confirms, within the user’s agreed limits, with external reasoning available when a step requires it.

#### Source in Idea

Explicit source material comes from sections 4.5, 6, and 8 of [the source idea](./double-software-project.md#double-software-project). The user clarified how Double identifies and confirms the goal before reuse.

#### Role in the Idea

Double finds a candidate goal artifact and asks the user to confirm that it matches their intent. On request, the external agent answers a reasoning request from Double by building a comparison table showing how the artifact matches the user's intent and expected outcomes, where it differs, and where the match is uncertain. The user decides whether to confirm the goal. When several realizations apply, Double ranks them and the user selects one. Reuse can save tokens by avoiding another AI pass to reconstruct the steps.

#### Related Concepts

- [Scoped and Revocable Action Authority](#concept-action-authority): Each launch follows the applicable permissions and approvals.

#### Boundaries

Goal confirmation establishes the intended outcome. The realization’s conditions of use, isolation requirements, permissions, and required approvals still govern execution. Expected token savings remain unmeasured.

#### Questions

None identified.

<a id="concept-durable-coordination"></a>

### concept-durable-coordination: Durable Work Coordination

#### Definition

Maintaining understandable goal-execution state across pauses, restarts, approvals, retries, and related work, including parallel independent parts and dependent results.

#### Source in Idea

Explicit in §3, 4.2, 4.6, 7.4, and 7.9 of [the source idea](./double-software-project.md#double-software-project).

#### Role in the Idea

Double keeps the starting request, project, artifact versions, constraints, and user decisions alongside the current step and intermediate results. After a pause, the procedure can distinguish completed actions from pending decisions and check which dependent steps can proceed.

#### Related Concepts

- [Reasoning Callback](#concept-reasoning-callback) is one reason a step may be waiting.
- [Intent-Linked Realization](#concept-intent-linked-realization) connects progress to the intended result.

#### Boundaries

A durable execution state is not the plan itself. Persistence alone does not define retry safety, result validity, or an execution engine. Parallel execution does not change the meaning of a path.

#### Questions

None identified.

<a id="concept-confidential-delegation"></a>

### concept-confidential-delegation: Confidential Delegation

#### Definition

Assigning part of a goal to a local or remote executor with only the information and authority needed for that part, while the initiating procedure tracks the result under user direction.

#### Source in Idea

Explicit source material comes from sections 4.7, 6, and 7.5 of [the source idea](./double-software-project.md#double-software-project). The user clarified the current boundary for indirect disclosure.

#### Role in the Idea

Double keeps the overall goal in the originating context. Before sending sensitive details to a remote executor, it explains which details the task requires and why, then waits for the user’s confirmation.

#### Related Concepts

- [Durable Work Coordination](#concept-durable-coordination): Delegated results return to the coordination of the overall goal.

#### Boundaries

Double limits task inputs, results, and metadata to the details needed for the delegated work. The current model accepts that an executor may infer parts of the broader goal from those details. Stronger confidentiality measures can be considered as the project develops.

#### Questions

None identified.

<a id="concept-action-authority"></a>

### concept-action-authority: Scoped and Revocable Action Authority

#### Definition

Permission the user can grant and revoke for a realization to access specific resources or perform specific actions.

#### Source in Idea

Explicit in §4.9, 7.6 of [the source idea](./double-software-project.md#double-software-project).

#### Role in the Idea

Separates possession of executable code from authority to cause effects and makes approval scope and revocation meaningful.

#### Related Concepts

- [Execution Isolation and Mediated Effects](#concept-execution-isolation): Isolation supports enforcement of the authorized action boundary.

#### Boundaries

Knowing where a realization came from or confirming its goal grants no authority to act. How users express permissions and how long approvals last remain design choices.

#### Questions

None identified.

<a id="concept-execution-isolation"></a>

### concept-execution-isolation: Execution Isolation and Mediated Effects

#### Definition

Limits on what running code can access or change, even if the code is compromised.

#### Source in Idea

Explicit source material comes from sections 4.7, 4.9, 6, and 10 of [the source idea](./double-software-project.md#double-software-project). The user clarified responsibility for both Double-managed and direct launches.

#### Role in the Idea

Makes limited authority meaningful even for untrusted or compromised executable code and for independently launched scripts.

Double enforces isolation for managed launches on local and remote systems.

#### Related Concepts

- [Scoped and Revocable Action Authority](#concept-action-authority): Authority defines allowed effects; isolation constrains the channels through which effects can occur.

#### Boundaries

For direct launches outside Double, the user and their execution environment are responsible for confidentiality and isolation. The script must warn the user about the risks and obtain affirmative confirmation before it performs its work. The warning and confirmation establish informed consent. The execution environment enforces isolation.

#### Questions

None identified.

<a id="concept-action-evidence"></a>

### concept-action-evidence: Action Evidence and Explainability

#### Definition

Records and verifiable evidence connecting an action to its goal and version, run, stage, and reason for permission.

#### Source in Idea

Explicit in §3, 4.10, 8 of [the source idea](./double-software-project.md#double-software-project).

#### Role in the Idea

Makes performed actions and authority decisions traceable for the person using shared goal programs.

#### Related Concepts

- [Scoped and Revocable Action Authority](#concept-action-authority): Evidence explains why an action was allowed.

#### Boundaries

A permission record alone is not proof that execution stayed within its boundaries or achieved the intended result. Evidence of an action is distinct from evidence of goal completion. A specific audit format is not selected.

#### Questions

None identified.

<a id="concept-controlled-process-evolution"></a>

### concept-controlled-process-evolution: Controlled Process Evolution

#### Definition

Changing Double’s own ways of working through proposal, validation, tests or simulation, approval, and a new version, with room for project adaptation and shared improvements.

#### Source in Idea

Explicit in §4.1, 4.10, 6 of [the source idea](./double-software-project.md#double-software-project).

#### Role in the Idea

Connects extensibility to reproducible and deliberate change, including the use of Double tools to maintain Double itself.

#### Related Concepts

- [Machine Module](#concept-machine-module): Machine implementations carry the behavior that evolves.

#### Boundaries

Self-development is a possibility, not an existing capability or unrestricted permission to self-modify. Local experimentation, sharing, and acceptance into Double are distinct transitions.

#### Questions

None identified.

## 4. Terms and Non-Concepts

| Term or entity | Why it remains supporting material |
| --- | --- |
| Double tools, user, host agent, executor | Actors with different responsibilities across the concepts; naming an actor alone does not explain the relevant relationship. |
| Idea, Knowledge, Goal, and Flow Machines | Named domains of machine behavior; this idea does not define each machine’s full conceptual model. |
| CLI, API, MCP, native SKILL, plugins | Interface and compatibility forms supporting domain continuity and access separation. |
| Search, context, catalog, registry | Operations or organizational structures supporting discovery and context assembly; no schema is selected. |
| Goal, path, plan, realization, result | Domain vocabulary retained in the intent-linked realization distinction; execution variants do not automatically create new paths. |
| GitHub, GitLab, public storage, cloud services | Examples of sharing infrastructure; commercial channels remain possible without defining a business model. |
| Bootstrap; installation; update | Lifecycle operations supporting module availability; the shell-to-CLI sequence is an illustrative installation arrangement. |
| Token use, energy costs, environmental impact | Expected consequences of reuse requiring measurement, not demonstrated properties. |

## 5. Candidate Inputs for Principle Synthesis

- The same machine operation is available through different interfaces. Its meaning, permissions, and checks travel together.
- A reasoning callback depends on both the original intent and the current inputs. A reply can become stale while a procedure waits.
- Integration preserves the source and purpose of executable work. The user chooses among applicable programs, and each launch has its own authority.
- Keeping enough context to resume work creates a separate question of how much to disclose to an executor.
- Isolation, authorization, and evidence cover different aspects of a launch. Responsibility for confinement depends on who manages it.
- Local adaptation and shared releases involve different decisions about the scope of a machine change.

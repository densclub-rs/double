---
id: double-software-project
kind: idea-artifact
status: release-candidate
produced-by: machine-of-ideas/idea-capture-agent
interaction-language: ru
artifact-language: en
derived-from:
  - user clarification on CLI and MCP operations, external agents, and reasoning callbacks on 2026-12-16
  - user-provided architectural scenarios on 2026-10-01
  - user clarification on external automated realizations on 2026-10-05
  - user clarification on machine catalogs and access functions on 2026-10-05
---

# Idea: Implementing Double as Software

## 1. Short Description

Double modules share [style selection](../double-styles/double-styles.md#Discovery%20and%20plan%20selection). Opening the same plan directly or through Double Agent should produce the same recommendations. Each module retains responsibility for its required checks.

**Double is an extensible set of software tools for maintaining projects through the workflows of Double's machines and reusing ways to achieve goals.** Through CLI and MCP, people and AI agents can work with artifacts, search local and external repositories, invoke machine operations, and run executable realizations. Once integrated, these realizations become Double commands that retain their links to the original goals, conditions of use, and checks for verifying results.

When a procedure needs judgment, it can ask an external AI agent for help and resume the same work with the answer, preserving the original context.

## 2. Context and Origins

The idea grew out of reflections on how to turn the knowledge accumulated in the project's ideas into a software product that helps people make sense of their personal knowledge and put it to use more easily and quickly. It connects the already discussed machines of ideas, goals, and knowledge with future software interfaces, integration with popular AI agents and LLM providers, and practical ways for people to use their accumulated knowledge on mobile devices and personal computers.

In the [overall vision of Double](../../Double.md), a digital twin represents a person's knowledge, skills, and capabilities in their interaction with the digital world. This independent, overarching idea describes implementing all of Double as software and clarifies its boundaries: what belongs to Double itself, what stays with external AI platforms, and how intellectual work turns into automated actions or actions that run automatically.

What follows is an architectural hypothesis for developing the idea, rather than a description of existing capabilities or an approved technical specification.

## 3. Problem and Motivation

Work with ideas, knowledge, and goals should remain continuous when switching AI providers or user environments. If the core logic lives in separate plugins for Claude, Codex, or other systems, Double's development becomes dependent on those integrations, and the accumulated context has to be recreated each time.

There is also a gap between a plan a person can understand and a program that can reliably carry it out over hours or days. This kind of execution needs persistent state, waiting for a person, parallel work, subgoals, and recovery from failures.

Shared goal programs may perform external actions and handle sensitive data. Their ability to run therefore needs to come with security, limited permissions, approval management, and an explanation of why a particular action was allowed.

## 4. Initial Description

### 4.1. The Double Platform

Double turns repeatable operations described in the skills of the Idea Machine, Knowledge Machine, Goal Machine, and Double Agent into software functions. These include creating artifacts from templates, resolving links, and checking structure. Skills guide external AI agents through the parts that require interpretation and dialogue. Double Agent is the existing machine for project assistance and maintenance. The software project relies on external agents for AI reasoning.

The machines' models, code, and behavior belong to the Double project. A separate declarative YAML contract for each machine is not needed: installing or updating a machine means updating the implementation of a Double module. The platform should support installing and updating these implementations both globally and within a particular user project. For example, in a given project, a user may use just one specific Double machine. What's more, while working on a project, the user may change and adapt a Double machine to their own needs. The Double project should provide ways to share these modifications among interested users, and the most successful changes should be accepted and incorporated into Double itself.

Double modules can run as standalone applications or supply operations to the shared toolset. Within a project, a project-specific machine version fully replaces the global version when both are available.

### 4.2. A Universal Interface and Thin Integrations

People can invoke Double directly from a shell. External AI agents can invoke the same operations through CLI commands or MCP tools. Each operation has the same meaning, permissions, and result checks through either interface.

At the start of an operation, the calling agent or shell user supplies the task context, including the original intent and relevant constraints. Double links this starting context to the project, the artifact versions in use, and the decisions already made. As the procedure advances, it tracks the current step and intermediate results alongside that starting context.

Calls can also flow back to the external agent. When a procedure needs reasoning, Double formulates a specific question for the agent working on the task. The agent receives the question and the relevant parts of the starting context and current progress. Its reply returns to the waiting step of the same operation.

An integration can deliver the question to the initiating agent in its existing conversation. A shell invocation can use a connected agent or expose the pending question for later continuation. The choice of transport and session mechanism remains open.

The proposed command family:

```text
double install ...
double goal ...
double idea ...
double knowledge ...
double flow ...
double search ...
double context ...
```

A skill or plugin for an AI platform explains to the local host agent how to use Double. The core logic stays inside Double. After the initial connection, new capabilities arrive through Double updates, without moving every new feature into the platform's plugin.

Automated capabilities can, when needed, be exported as a native SKILL, for example through `double goal --export skill --target claude ...`, or made available through MCP. A capability like this may rely on a standalone external script. SKILL and MCP let users distribute an implementation or provide access to it; they do not require its core logic to move into a plugin for a particular AI platform.

The Double project defines ways to share accumulated knowledge both about the project itself and about other areas of an individual user's activity where Double is used.

### 4.3. Search, Context, and Project Scope

Each machine has its own catalog for publishing the corresponding artifacts: ideas, goals, or knowledge. A machine module loaded into Double implements functions for accessing its catalogs and registries. Through these functions, Double can search for published artifacts and available realizations, access related materials, and clarify the working context. Knowledge of how the catalogs are organized and how to access them belongs to the corresponding machine module.

Unified search covers local and external repositories made available to Double. An external agent does not need to choose an entity type in advance: a query such as `double search "distributed execution"` may return related goals, ideas, knowledge, and flows.

`double context` provides compact working context: related ideas, knowledge, goals, flows, decisions, and possibly code. This lets an external agent start with an already accumulated and organized knowledge base, drawing on the individual and shared experience of Double users.

A project is a working scope of its own. Creating and searching for entities should be possible both globally and within a project. See [Project and Group Knowledge](../double-agent/double-agent-concepts.md#Project%20and%20Group%20Knowledge) for knowledge scopes within project work. Projects may be local, accessible only to a particular user, or shared with a limited audience or the public. In any case, Double should maintain a registry of available knowledge sources for finding additional ideas, goals, and knowledge.

Sharing accumulated ideas, goals, and knowledge should rely on publicly available Internet methods and services, such as GitLab and GitHub, public file storage, or cloud services. The Double project does not prohibit commercial or paid distribution of knowledge, but this would require dedicated private commercial channels for distributing information, built on the open part of Double.

### 4.4. Installation and Updates

Installation starts with a minimal shell bootstrap:

```text
install.sh → Double CLI → manage the remaining capabilities through Double
```

The shell handles OS/arch detection, downloading, verification, and PATH setup. Complex installation logic and further management belong to Double. Installation, updates, and integration of Double modules should support both global and local (project) use.

### 4.5. From Intention to Repeatable Work

Double helps people clarify their ideas and goals and learn ways to achieve them. As experience accumulates, repeatable work can be handed over to Double, keeping its connection to the person's intention (an idea or plan), the criteria for the result, and the approval points for states that can be reached.

The form used to describe this work and the way it becomes executable actions and code are not fixed here. What matters is the ability to collapse and automate repeated manual actions into either software modules for the Double runtime or external shell scripts that can run on their own. One example is setting up a personal workspace on a computer. Another is simplifying and automating verification of the state reached: for example, documenting the process of obtaining a required document to preserve the nuances of navigating bureaucratic procedures.

Double uses machine catalogs to discover executable realizations alongside their source goals and plans. A plan may have several realizations. For example, a user can select a shell script published with a goal in another repository. Double can retrieve the selected version and expose it as a CLI command and an MCP tool. The operation retains its link to the originating goal and plan, repository, author and version, conditions of use, and result checks. Connecting a program makes it available for later invocation. At each launch, Double checks applicability and permissions for the selected version through either interface.

Execution inside the Double runtime is not required for every automated function: a standalone script can do its job without it. An executable realization and the way to access it are distinct: the script does the work, while SKILL or MCP makes that capability available to agents.

Double returns candidate goals for the user to confirm. On request, a matching procedure asks the external agent to compare the original intent and expected outcomes with a candidate goal. The agent returns a table of matches, differences, and uncertainties. The user decides whether the goal matches. If several realizations apply, Double ranks them and the user chooses which to run.

If the confirmed goal has a collapsed automatic realization, such as a script, Double can reuse it without asking an external AI agent to work out the steps again. The realization remains subject to its conditions of use, isolation requirements, permissions, and required approvals. Reusing the script is expected to reduce token use by avoiding repeated AI work on a mastered task.

### 4.6. Long-Running Work and Related Goals

Double preserves the state of a procedure across restarts, pauses, pending reasoning requests, and user decisions. The external agent manages the conversation. Double keeps the link between each request, its starting context, and the step awaiting a reply. Before continuing, the procedure checks that the reply still applies to that step and its inputs. A changed goal or a late answer to a superseded question may require renewed review.

Independent parts of the work can run in parallel, while dependent parts take each other's results into account. The user can inspect, pause, resume, or cancel the work. Before resuming or retrying, Double checks completed actions, pending decisions, and outstanding delegated work against the original request and the current inputs of each dependent step.

### 4.7. Local and Remote Execution

Double should allow work to run both locally and through remote installations of Double. Where it runs should not change the meaning of the assigned task or its expected result. For example, management and control may happen on a mobile device, while the actual actions take place on a personal computer or remote server.

An executor receives only the information and permissions needed for its part of the work. The initiating procedure tracks the delegated result. The user directs the overall goal, with help from an external agent when needed.

For confidential delegation, Double limits the context shared through task inputs, results, and metadata to what the delegated work requires. Before sending sensitive information remotely, Double explains what is needed and why and obtains user confirmation. At this stage, the executor may infer parts of the broader goal from the necessary context. Double can revisit this boundary as the project develops.

### 4.8. Independence from External Environments

Double owns the machine operations and project state. External AI agents interpret intent, reason about unresolved questions, and conduct the conversation with the user. A direct shell command can complete work that requires no AI reasoning.

Double should be able to evolve independently of a particular LLM provider, storage system, or execution location. The specific internal design that enables this separation is not chosen here.

### 4.9. Permissions, Policies, and Isolation

Double treats external code, ideas, goals, and knowledge as untrusted by default. Choosing a realization does not by itself authorize its actions.

For every run it manages, locally or remotely, Double isolates the realization and limits its access to the resources and actions the task requires and the user has authorized. These limits apply equally through CLI and MCP. Even compromised code must be unable to obtain the user’s credentials or cause unauthorized external effects.

Users can review and revoke permissions and find out why Double allowed an action. Before sending sensitive information to a remote executor, Double explains what the task requires and why, then waits for the user’s confirmation.

When users run a script directly outside Double, they and their execution environment are responsible for confidentiality and isolation. The script must warn them about the risks and wait for explicit confirmation before acting.

The permission model, the scope and duration of individual approvals, and the means of enforcing isolation remain open for later design.

### 4.10. Explainable Actions and Process Development

Audit records and verifiable evidence should make it possible to establish what action was performed, which goal and version it belonged to, in which run and at which stage of work, and why it was allowed. For a goal run, Double connects the authorization to the relevant [Stage Execution Record](../machine-of-goals/machine-of-goals-concepts.md#Stage%20Execution%20Record). Permission alone establishes neither successful execution nor goal completion. Sharing sensitive evidence remotely requires the same confirmation as delegation under §4.7.

Project maintainers can use Double to evolve machine behavior through the following process.

```text
proposal → validation → tests/simulation → approval → new version
```

Maintainers can apply these same machines to the Double project. Double Agent governs change review through [Reveal Findings Before Plan Agreement](../double-agent/double-agent-principles.md#Reveal%20Findings%20Before%20Plan%20Agreement) and [Respect Local Choice and Public Foundations](../double-agent/double-agent-principles.md#Respect%20Local%20Choice%20and%20Public%20Foundations), [Separate Integration and Publication Decisions](../double-agent/double-agent-principles.md#Separate%20Integration%20and%20Publication%20Decisions). A shared release requires validation evidence and approval linked to the resulting version, even when a change has already worked locally.

## 5. Key Elements

| Element | Role in the Idea |
| --- | --- |
| User | Expresses intentions, refines plans, and makes decisions at approval points |
| Double | Provides machine operations, connects executable realizations, and preserves procedure state |
| External AI agent | Invokes Double tools, answers reasoning requests, and discusses choices with the user |
| Idea / Knowledge / Goal / Flow Machines | Develop ideas, preserve knowledge, work with goals, and change processes |
| Project | Defines the working context and connects project artifacts |
| CLI / API / MCP | Expose shared operations to shell users and external agents |
| Search / Context | Find entities of different kinds and gather working context |
| Goal / way to achieve it / result | Connect the person's intention to actions and verification of the result |
| Coordination and work state | Allow long-running work to continue and its parts to stay coordinated |
| Task / executor / result | Define the boundaries of the delegated part of the work |
| User permissions | Define which resources a realization may access and which actions it may perform |
| Execution isolation and traceability | Keep actions within authorized limits and explain why they were allowed |

## 6. Assumptions

- A proven way to achieve a goal can be made repeatable and handed over to Double within agreed limits, preserving the meaning of the work and human control.
- A stable interface will allow Double's machines to evolve without requiring changes to integrations with LLM platforms, keeping those integrations thin and easy to maintain.
- Sufficient context can be assembled for an individual task without giving the executor the entire plan.
- Double can keep even compromised code within the limits authorized for a task. This assumption requires a threat model and verification of isolation.
- Global and project implementations of machines can be updated in a controlled way, keeping new ways of working with knowledge reproducible.

## 7. Examples and Scenarios

1. **Connecting and developing Double.** The user installs the CLI through a bootstrap and connects a thin integration to an external agent. A new machine capability appears after updating Double.
2. **Starting work in a project.** The agent calls `double context` and `double search`, gets related knowledge, ideas, goals, and processes, then continues working in the project context.
3. **Handing over mastered work.** A person works with Double to refine and verify a way to achieve a goal. Once it is mastered, Double takes over the repeatable actions within agreed limits of independence.
4. **A long-running goal with human involvement.** Independent parts of the work run in parallel; one waits for approval. State is preserved, and execution continues after a restart and a decision.
5. **Delegating part of a goal.** Double gives a remote executor a separate task and the context it needs. The executor returns a result without receiving the whole intent.
6. **A controlled external action.** A realization needs to publish a report. The user has authorized reading the source data only. Double blocks publication until the user authorizes it and keeps the decision available for review.
7. **Developing its own process.** The Flow Machine takes a change through proposal, validation, testing or simulation, approval, and the release of a new version.
8. **Connecting a realization.** A user selects a workspace setup script from a goal in an external repository. Double exposes the script through CLI and MCP. The user or an agent can invoke it later with the original checks.
9. **Returning to a project task after reasoning.** The user asks an agent to review a proposed concept for an existing idea. Double finds two similar cards and asks the initiating agent whether either covers the intended meaning. The agent compares their boundaries in light of the user's original request. Double returns the comparison to the pending review for that idea, so the user can decide whether to reuse a card or describe a new concept.

## 8. Signs of Value

- Reusing a ready-made automatic realization without a host agent avoids unnecessary AI calls and token use. The expected effect is lower computing and energy costs and a smaller associated environmental impact; the size of this effect needs to be assessed.
- Accumulated knowledge and ways of working can be preserved when switching external LLM environments.
- Work on a plan can become the basis for repeatable execution while keeping its connection to human intention.
- Long-running goals can continue after pauses and failures without losing state.
- Local and remote execution can use the same task model.
- Limiting the context provided can reduce information disclosure during delegation.
- Control over permissions and the provenance of actions can make shared goal programs easier for the user to understand.

These are the idea's expected effects; measurements and practical evidence are not yet available.

## 9. Open Questions

There are no open questions at the idea level.

## 10. Scope and What Falls Outside the Idea

The current scope covers Double's machines and context, interaction interfaces, the transition from intention to action, long-running execution, security, and controlled process development.

The current approach relies on external AI agents for reasoning. Building an autonomous AI agent of Double's own remains a theoretical possibility. The project may revisit it if a concrete need arises and there is a clear case for why Double should provide its own agent.

The core logic stays within Double rather than moving into plugins for LLM platforms or external AI agents. Native skills remain a compatibility format for major AI agents. Programming languages and architecture will be determined and refined during development.

This initial description does not choose a format for describing work, an execution model, Double's implementation language, a database, a transport, an isolation mechanism, or a final API design. The idea does not set an implementation plan or change the machines' existing working contracts. This broad idea provides a basis for defining the core concepts and principles of the Double toolset.

For external automatic realizations, this idea leaves the registry format, metadata schema, MCP server, and SKILL packaging method to later work. Section 4.9 assigns responsibility by launch mode and leaves the enforcement mechanisms to implementation.

## 11. Related Ideas

- [Double: the overall vision of a digital twin](../../Double.md) — knowledge, skills, and a person's interaction with the digital world.
- [Machine of Ideas](../machine-of-ideas/machine-of-ideas.md) — developing an initial thought into lasting artifacts.
- [Machine of Goals](../machine-of-goals/machine-of-goals.md) — a target state, paths to reach it, plans, and their realizations.
- [Machine of Knowledge](../machine-of-knowledge/machine-of-knowledge.md) — extracting and preserving knowledge.
- [Double Agent](../double-agent/double-agent.md) — human direction and review of machine changes.

## 12. Notes

The agreed basic project rules are preserved in the knowledge artifact [Double Project](../../knowledge/double-project/double-project.md): the source tree location and the requirement to write knowledge artifacts in English.

**Revisit later — MCP tool for concept discovery.** Explore an MCP tool within the Double software project that builds a searchable index from existing concept cards. Before adding a concept card or opening a clarification question, use the index to find related definitions and boundaries across ideas. Link to an existing card when it covers the same concept, and document only what the current idea adds.

## 13. Development Artifacts

Links to machine cards lead to the original definitions. For those entries the summary describes their application in Double.

### 13.1 Concepts

[Concept artifact](./double-software-project-concepts.md) was extracted in `strict-research` mode. All concept-local questions have been addressed.

| Concept | Summary |
| --- | --- |
| [Standalone and Composable Software Modules](./double-software-project-concepts.md#Standalone%20and%20Composable%20Software%20Modules) | Double modules can run independently or contribute operations to the shared CLI and MCP toolset. |
| [Machine Module](./double-software-project-concepts.md#Machine%20Module) | An installable implementation that owns a Double machine’s models, behavior, and knowledge of how to access its catalogs and registries. |
| [Machine Operation](./double-software-project-concepts.md#Machine%20Operation) | A repeatable part of a machine workflow that Double can perform through either a CLI command or an MCP tool. |
| [Domain Continuity Across Environments](./double-software-project-concepts.md#Domain%20Continuity%20Across%20Environments) | The persistence of Double’s domain meaning and accumulated work when the host agent, LLM provider, storage system, or execution location changes. |
| [Context Assembly Through Machine-Owned Discovery](./double-software-project-concepts.md#Context%20Assembly%20Through%20Machine-Owned%20Discovery) | Finding related artifacts and realizations across entity types and assembling compact context through the access functions owned by machine modules. |
| [Reasoning Callback](./double-software-project-concepts.md#Reasoning%20Callback) | A request from a running Double procedure to an external AI agent for a judgment needed at a particular step. |
| [Collapsed Plan Realization](../machine-of-goals/machine-of-goals-concepts.md#Collapsed%20Plan%20Realization) | §4.5 · Connect a program to its goal, plan, version, and checks. |
| [Integration of Executable Realizations](./double-software-project-concepts.md#Integration%20of%20Executable%20Realizations) | Making a selected version of a program from a local or external repository available as a Double command and an MCP tool. |
| [Realization and Access Separation](./double-software-project-concepts.md#Realization%20and%20Access%20Separation) | The distinction between the executable work and the mechanism through which an agent discovers or invokes that work. |
| [Interactive and Automatic Execution](../machine-of-goals/machine-of-goals-concepts.md#Interactive%20and%20Automatic%20Execution), [Human Direction](../double-agent/double-agent-concepts.md#Human%20Direction) | §4.5 · Confirm the goal and let the user select a realization. |
| [Documented Plan Realization](../machine-of-goals/machine-of-goals-concepts.md#Documented%20Plan%20Realization), [Plan Explanation and Control](../machine-of-goals/machine-of-goals-concepts.md#Plan%20Explanation%20and%20Control) | §§4.6–4.7 · Use stage records and plan dependencies to decide which steps can resume. |
| [Confidential Delegation](./double-software-project-concepts.md#Confidential%20Delegation) | Assigning part of a goal to a local or remote executor with only the information and authority needed for that part, while the initiating procedure tracks the result under user direction. |
| [Scoped and Revocable Action Authority](./double-software-project-concepts.md#Scoped%20and%20Revocable%20Action%20Authority) | Permission the user can grant and revoke for a realization to access specific resources or perform specific actions. |
| [Execution Isolation and Mediated Effects](./double-software-project-concepts.md#Execution%20Isolation%20and%20Mediated%20Effects) | Limits on what running code can access or change, even if the code is compromised. |
| [Stage Execution Record](../machine-of-goals/machine-of-goals-concepts.md#Stage%20Execution%20Record), [Traceability](../machine-of-ideas/machine-of-ideas-concepts.md#Traceability) | §4.10 · Record the action at its stage. Double also records why the action was allowed. |
| [Machine Development](../double-agent/double-agent-concepts.md#Machine%20Development), [Informed Change Agreement](../double-agent/double-agent-concepts.md#Informed%20Change%20Agreement), [Self-Evolving Working Form](../machine-of-ideas/machine-of-ideas-concepts.md#Self-Evolving%20Working%20Form), [Local and Public Contexts](../double-agent/double-agent-concepts.md#Local%20and%20Public%20Contexts) | §4.10 · Review machine changes before a shared release. |

### 13.2 Principles

[Principle artifact](./double-software-project-principles.md) was synthesized in `strict-research` mode. All principle-local questions have been addressed.

| Principle | Summary | Related concepts |
| --- | --- | --- |
| [Keep Machine Operations Consistent Across Interfaces](./double-software-project-principles.md#Keep%20Machine%20Operations%20Consistent%20Across%20Interfaces) | For the same project and user authority, CLI and MCP apply the same machine rules and checks. | [Machine Operation](./double-software-project-concepts.md#Machine%20Operation), [Standalone and Composable Software Modules](./double-software-project-concepts.md#Standalone%20and%20Composable%20Software%20Modules), [Machine Module](./double-software-project-concepts.md#Machine%20Module), [Domain Continuity Across Environments](./double-software-project-concepts.md#Domain%20Continuity%20Across%20Environments), [Context Assembly Through Machine-Owned Discovery](./double-software-project-concepts.md#Context%20Assembly%20Through%20Machine-Owned%20Discovery) |
| [Return Agent Reasoning to the Step That Requested It](./double-software-project-principles.md#Return%20Agent%20Reasoning%20to%20the%20Step%20That%20Requested%20It) | Keep the original intent and verify that a reply still applies to the waiting step. | [Machine Operation](./double-software-project-concepts.md#Machine%20Operation), [Reasoning Callback](./double-software-project-concepts.md#Reasoning%20Callback), [Stage Execution Record](../machine-of-goals/machine-of-goals-concepts.md#Stage%20Execution%20Record) |
| [Plan Is Project, Algorithm Is Realization](../machine-of-goals/machine-of-goals-principles.md#Plan%20Is%20Project,%20Algorithm%20Is%20Realization), [Goal and Plan Must Not Be Separated](../machine-of-goals/machine-of-goals-principles.md#Goal%20and%20Plan%20Must%20Not%20Be%20Separated) | §4.5 · Connect a program to its goal, plan, version, and checks. | [Collapsed Plan Realization](../machine-of-goals/machine-of-goals-concepts.md#Collapsed%20Plan%20Realization) |
| [Automation Under User Control](../machine-of-goals/machine-of-goals-principles.md#Automation%20Under%20User%20Control), [Active Assistance Under Human Direction](../double-agent/double-agent-principles.md#Active%20Assistance%20Under%20Human%20Direction) | §4.5 · Confirm the goal and let the user select a realization. | [Interactive and Automatic Execution](../machine-of-goals/machine-of-goals-concepts.md#Interactive%20and%20Automatic%20Execution), [Human Direction](../double-agent/double-agent-concepts.md#Human%20Direction) |
| [Record a Realization at Its Start](../machine-of-goals/machine-of-goals-principles.md#Record%20a%20Realization%20at%20Its%20Start), [Plan as an Understandable Transition Graph](../machine-of-goals/machine-of-goals-principles.md#Plan%20as%20an%20Understandable%20Transition%20Graph), [Preserve Execution as Evidence and Documentation](../machine-of-goals/machine-of-goals-principles.md#Preserve%20Execution%20as%20Evidence%20and%20Documentation) | §§4.6–4.7 · Use stage records and plan dependencies to decide which steps can resume. | [Documented Plan Realization](../machine-of-goals/machine-of-goals-concepts.md#Documented%20Plan%20Realization), [Plan Explanation and Control](../machine-of-goals/machine-of-goals-concepts.md#Plan%20Explanation%20and%20Control) |
| [Share Only What the Delegated Task Needs](./double-software-project-principles.md#Share%20Only%20What%20the%20Delegated%20Task%20Needs) | Limit disclosure and permissions to the task and obtain user confirmation before sending sensitive information remotely. | [Confidential Delegation](./double-software-project-concepts.md#Confidential%20Delegation), [Scoped and Revocable Action Authority](./double-software-project-concepts.md#Scoped%20and%20Revocable%20Action%20Authority) |
| [Enforce Isolation at the Point of Execution](./double-software-project-principles.md#Enforce%20Isolation%20at%20the%20Point%20of%20Execution) | Double isolates managed launches. Direct launches require a warning, user confirmation, and confinement by the user’s environment. | [Execution Isolation and Mediated Effects](./double-software-project-concepts.md#Execution%20Isolation%20and%20Mediated%20Effects), [Scoped and Revocable Action Authority](./double-software-project-concepts.md#Scoped%20and%20Revocable%20Action%20Authority), [Realization and Access Separation](./double-software-project-concepts.md#Realization%20and%20Access%20Separation) |
| [Preserve Execution as Evidence and Documentation](../machine-of-goals/machine-of-goals-principles.md#Preserve%20Execution%20as%20Evidence%20and%20Documentation), [Automation Under User Control](../machine-of-goals/machine-of-goals-principles.md#Automation%20Under%20User%20Control) | §4.10 · Record the action at its stage. Double also records why the action was allowed. | [Stage Execution Record](../machine-of-goals/machine-of-goals-concepts.md#Stage%20Execution%20Record), [Traceability](../machine-of-ideas/machine-of-ideas-concepts.md#Traceability) |
| [Evolve Traceably](../machine-of-ideas/machine-of-ideas-principles.md#Principle:%20Evolve%20Traceably), [Reveal Findings Before Plan Agreement](../double-agent/double-agent-principles.md#Reveal%20Findings%20Before%20Plan%20Agreement), [Respect Local Choice and Public Foundations](../double-agent/double-agent-principles.md#Respect%20Local%20Choice%20and%20Public%20Foundations), [Separate Integration and Publication Decisions](../double-agent/double-agent-principles.md#Separate%20Integration%20and%20Publication%20Decisions) | §4.10 · Review machine changes before a shared release. | [Machine Development](../double-agent/double-agent-concepts.md#Machine%20Development), [Informed Change Agreement](../double-agent/double-agent-concepts.md#Informed%20Change%20Agreement), [Self-Evolving Working Form](../machine-of-ideas/machine-of-ideas-concepts.md#Self-Evolving%20Working%20Form), [Local and Public Contexts](../double-agent/double-agent-concepts.md#Local%20and%20Public%20Contexts) |

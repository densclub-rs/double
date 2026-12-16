---
id: double-software-project-principles
kind: principle-artifact
mindmap-plugin: basic
produced-by: machine-of-ideas/principle-synthesis-agent
interaction-language: ru
artifact-language: en
publication-path: ideas/double-software-project/double-software-project-principles.md
derived-from:
  - double-software-project
  - double-software-project-concepts
---

# Implementing Double as Software: Principles

Idea [Implementing Double as Software](./double-software-project.md#double-software-project)

## 1. Principle Synthesis Summary

A person in a shell and an external agent can use the same Double operations. A procedure can ask the agent for judgment while preserving the original task and the user's decisions. An integrated program remains traceable to its source and purpose through either interface.

The user chooses among applicable realizations and controls sensitive transfers. The execution environment enforces the limits of a launch, and evidence supports later review. Project adaptations enter shared releases through validation and approval.

## 2. Working Definition of Principle

A principle is a stable rule for judging future decisions. It guides choices across possible implementations while leaving specific requirements and designs to later work.

## 3. Core Principles

<a id="principle-domain-ownership"></a>

### principle-domain-ownership: Keep Machine Operations Consistent Across Interfaces

#### Statement

Let the owning machine module define each operation. Give shell users and external agents the same behavior, permissions, and result checks through CLI and MCP.

#### Derived From

- [Machine Operation](./double-software-project-concepts.md#concept-machine-operation), [Standalone and Composable Software Modules](./double-software-project-concepts.md#concept-standalone-and-composable-modules), [Machine Module](./double-software-project-concepts.md#concept-machine-module), [Domain Continuity Across Environments](./double-software-project-concepts.md#concept-domain-continuity), and [Context Assembly Through Machine-Owned Discovery](./double-software-project-concepts.md#concept-context-assembly).
- Explicit in idea §§4.1–4.4 and 4.8. Stable behavior depends on machine ownership while integrations provide access.

#### Rationale

Changing a host or integration should preserve how Double interprets accumulated work.

#### Implications Without Implementation

- Let adapters rely on the owning module for domain behavior and discovery.
- Use the complete project-specific version within that project when both project and global versions are available.

#### Boundaries

A shell command and an MCP tool can present results differently. The underlying operation uses the same project context and machine version.

#### Anti-Patterns

- Reimplementing machine rules independently in every host integration.
- Mixing the behavior of two installed versions within one project.

#### Questions

None identified.

<a id="principle-reasoning-callback"></a>

### principle-reasoning-callback: Return Agent Reasoning to the Step That Requested It

#### Statement

When a procedure needs judgment, send the external agent a focused question with the relevant starting context and current evidence. Apply its answer only to the requesting step while the question and inputs still hold.

#### Derived From

- [Machine Operation](./double-software-project-concepts.md#concept-machine-operation), [Reasoning Callback](./double-software-project-concepts.md#concept-reasoning-callback), and [Durable Work Coordination](./double-software-project-concepts.md#concept-durable-coordination).
- Explicit in idea §§4.2, 4.6, 4.8, and 7.9. Double tracks the procedure while the external agent interprets the task in the user's conversation.

#### Rationale

Two reviews can involve the same concept cards and different intentions. The original request determines which distinction matters. An edit during the review can change the evidence behind the agent's answer.

#### Implications Without Implementation

- Preserve the task, project, relevant versions, decisions, and pending question across the exchange.
- Reassess a reply if the underlying artifact changed. Keep a pending question available when a shell invocation has no connected agent.
- Leave goal confirmation, selection, and approvals with the user.

#### Boundaries

The integration may use an existing conversation or resume later. The principle leaves delivery and storage mechanisms open.

#### Anti-Patterns

- Applying a late reply to the most recent operation simply because it concerns the same artifact.
- Treating an agent's recommendation as the user's approval.

#### Questions

None identified.

<a id="principle-realization-provenance"></a>

### principle-realization-provenance: Preserve the Origin and Purpose of Integrated Programs

#### Statement

Keep each Double command and MCP tool linked to the selected program version, its origin, the goal and plan it serves, its conditions of use, and its result checks.

#### Derived From

- [Integration of Executable Realizations](./double-software-project-concepts.md#concept-realization-integration), [Intent-Linked Realization](./double-software-project-concepts.md#concept-intent-linked-realization), and [Realization and Access Separation](./double-software-project-concepts.md#concept-realization-access).
- Explicit in idea §§4.3, 4.5, and 7.8. A program acquired from a repository can later be invoked through several interfaces.

#### Rationale

A caller who encounters a command long after installation needs to know what it does, where it came from, and how to judge its result.

#### Implications Without Implementation

- Keep the repository, author, and version available alongside the purpose and checks.
- Apply the same conditions when a shell user and an external agent invoke the same program.
- Evaluate permissions and applicability for each launch.

#### Boundaries

Provenance supports review. The user controls selection, and the execution environment enforces permissions.

#### Anti-Patterns

- Publishing a script under a convenient command name while losing its source goal.
- Treating installation as approval to execute the program.

#### Questions

None identified.

<a id="principle-confirm-intent-before-reuse"></a>

### principle-confirm-intent-before-reuse: Confirm the Goal Before Reusing Its Realization

#### Statement

Ask the user to confirm the goal. When several realizations apply, Double ranks them and the user chooses which to run. Check the selected realization’s conditions before execution.

#### Derived From

- [Intent-Linked Realization](./double-software-project-concepts.md#concept-intent-linked-realization), [Realization and Access Separation](./double-software-project-concepts.md#concept-realization-access), and [User-Directed Reuse of Mastered Work](./double-software-project-concepts.md#concept-bounded-autonomy).
- Explicit in idea §4.5 and the user's clarification. Goal matching establishes the intended outcome for reusable work.

#### Rationale

An existing script can save repeated reasoning while preserving the purpose, checks, and approvals of the mastered work.

#### Implications Without Implementation

- On request, show the user a comparison table with matches, differences, and uncertainties before asking for goal confirmation.
- Follow the Machine of Goals principle of [Automation Under User Control](../machine-of-goals/machine-of-goals-principles.md#principle-automation-under-user-control) when offering a reusable command.
- Preserve each realization's checks and required permissions when using it through any supported access channel.

#### Boundaries

The user decides whether the goal matches. The realization's execution checks and approvals govern the subsequent run.

#### Anti-Patterns

- Treating search similarity as goal confirmation.
- Treating confirmation of the goal as permission for every action in a realization.

#### Questions

None identified.

<a id="principle-continuity-of-control"></a>

### principle-continuity-of-control: Preserve Control Across Pauses and Delegation

#### Statement

Preserve the user's ability to inspect, pause, resume, or cancel work across restarts and delegated execution. Keep each result tied to the step and dependencies that produced it.

#### Derived From

- [Durable Work Coordination](./double-software-project-concepts.md#concept-durable-coordination) and [Confidential Delegation](./double-software-project-concepts.md#concept-confidential-delegation).
- Explicit in idea §§4.6–4.7. Long-running work can pause while independent parts continue.

#### Rationale

Pauses, retries, and remote work change when and where actions occur. Their results and dependencies still belong to the same goal.

#### Implications Without Implementation

- On resumption, account for pending decisions, completed actions, and outstanding delegated work.
- Preserve the starting context alongside progress, including the state of any [reasoning callback](#principle-reasoning-callback).
- Coordinate parallel work according to dependencies and reconcile completed results with the overall goal.

#### Boundaries

The principle applies to the coordination of work. Individual executors remain responsible for their assigned tasks.

#### Anti-Patterns

- Resuming work without accounting for completed or pending external actions.
- Giving a delegated executor responsibility for the overall goal.

#### Questions

None identified.

<a id="principle-minimum-delegated-context"></a>

### principle-minimum-delegated-context: Share Only What the Delegated Task Needs

#### Statement

Limit the information and authority given to an executor to what the delegated task needs. Apply the same limit to inputs, results, and metadata.

#### Derived From

- [Confidential Delegation](./double-software-project-concepts.md#concept-confidential-delegation) and [Scoped and Revocable Action Authority](./double-software-project-concepts.md#concept-action-authority).
- Explicit in idea §§4.7 and 4.9. The scope of a delegated task sets the boundary for disclosure and authority.

#### Rationale

Double can preserve the broader goal in the starting context while giving the executor enough to produce the assigned result.

#### Implications Without Implementation

- Evaluate each shared detail against the needs of the delegated work.
- Before sending sensitive information to a remote executor, tell the user what information is needed and why. Send it only after the user confirms.
- Keep permissions scoped to the actions required for that work.

#### Boundaries

The current model accepts that an executor may infer parts of the broader goal from necessary details. Stronger confidentiality measures remain available for later consideration.

#### Anti-Patterns

- Passing the full goal context by default.
- Adding irrelevant project or user details to delegated inputs or metadata.

#### Questions

None identified.

<a id="principle-enforce-execution-boundaries"></a>

### principle-enforce-execution-boundaries: Enforce Isolation at the Point of Execution

#### Statement

Double enforces isolation and scoped authority for every launch it manages, whether local or remote. For a direct launch outside Double, the user and their execution environment are responsible for confidentiality and isolation. The script must warn the user and receive affirmative confirmation before doing its work.

#### Derived From

- [Execution Isolation and Mediated Effects](./double-software-project-concepts.md#concept-execution-isolation), [Scoped and Revocable Action Authority](./double-software-project-concepts.md#concept-action-authority), and [Realization and Access Separation](./double-software-project-concepts.md#concept-realization-access).
- Explicit in idea §§4.7 and 4.9 and the user's clarification. The launch context determines who enforces the boundary.

#### Rationale

Isolation constrains the effects that code can produce. A warning makes the responsibility for a direct launch visible before the script acts.

#### Implications Without Implementation

- Apply the same isolation responsibility to local and remote launches managed by Double.
- Treat scope, revocation, and authorization as part of managed execution.
- Stop a direct launch if the user declines or no affirmative confirmation is available.

#### Boundaries

The warning and confirmation establish consent. The execution environment provides confinement. How to enforce isolation and recognize a direct launch remains open.

#### Anti-Patterns

- Treating provenance or export format as evidence of isolation.
- Starting a direct script's work before the user confirms.

#### Questions

None identified.

<a id="principle-trace-actions"></a>

### principle-trace-actions: Make Authorized Actions Traceable

#### Statement

Keep enough evidence to establish which goal and version an action served, where it occurred in the run, and why it was authorized.

#### Derived From

- [Action Evidence and Explainability](./double-software-project-concepts.md#concept-action-evidence) and [Scoped and Revocable Action Authority](./double-software-project-concepts.md#concept-action-authority).
- Explicit in idea §§4.9–4.10. An explanation of an action depends on evidence of the authorization and execution context.

#### Rationale

A user can review what happened and check whether the action stayed within the authority they granted.

#### Implications Without Implementation

- Preserve the relationship between action evidence, the applicable authorization, and the run.
- Apply the same user confirmation rule when evidence for reviewing a delegated action requires sending sensitive information to the remote side.

#### Boundaries

The principle leaves the form, retention, and audience of the record to later decisions.

#### Anti-Patterns

- Recording an outcome without retaining why the action was allowed.
- Copying the full delegated payload into an audit record by default.

#### Questions

None identified.

<a id="principle-validate-machine-evolution"></a>

### principle-validate-machine-evolution: Validate Machine Changes Before Release

#### Statement

Keep project adaptation possible and require evidence and approval before a machine behavior change becomes part of a shared release.

#### Derived From

- [Controlled Process Evolution](./double-software-project-concepts.md#concept-controlled-process-evolution) and [Machine Module](./double-software-project-concepts.md#concept-machine-module).
- Explicit in idea §§4.1 and 4.10. Local experimentation and shared adoption have different decision boundaries.

#### Rationale

Local use can uncover better ways of working. Validation and approval make changes to shared behavior deliberate and reviewable.

#### Implications Without Implementation

- Evaluate proposed behavior through validation and tests or simulation before release.
- Preserve the connection between the approved proposal and the resulting version.

#### Boundaries

Double Agent owns the detailed process for changing and releasing machines.

#### Anti-Patterns

- Treating a successful local adaptation as approval for shared release.
- Publishing changed behavior without evidence of validation.

#### Questions

None identified.

## 4. Trade-offs and Tensions

- A callback needs enough context for a sound judgment. [Limits on disclosure](#principle-minimum-delegated-context) apply to the material shared with an external agent.
- [Integrating a program](#principle-realization-provenance) makes it convenient to invoke. [User choice](#principle-confirm-intent-before-reuse) and execution checks still govern its use.
- Confidential delegation limits disclosure, while traceability may require some sensitive context to remain available for review.
- Standalone execution improves portability and places responsibility for confinement in the user's environment. Managed execution places that responsibility with Double.

## 5. Candidate Inputs for Future Stages

- Compare the same machine operation through CLI and MCP, including its permissions and result checks.
- Consider how a pending review resumes if the source artifact changes while an agent is preparing an answer.
- Follow a program from repository discovery to a later invocation to evaluate provenance and user choice.
- Use execution responsibility and traceability to evaluate proposals for managed and direct launches.

## 6. Rejected or Deferred Candidate Principles

- A guarantee against inferences by delegated executors is deferred. The current confidentiality boundary limits what Double shares to the needs of the delegated task.
- An autonomous Double AI agent remains a theoretical option under §10. Revisit it only if a concrete need and a reason to build one emerge.

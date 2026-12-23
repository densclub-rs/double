---
id: double-software-project-principles
kind: principle-artifact
mindmap-plugin: basic
produced-by: machine-of-ideas/principle-synthesis-agent
interaction-language: ru
artifact-language: en
publication-path: ideas/double-software-project/double-software-project-principles.md
derived-from:
  - machine-of-goals-principles
  - machine-of-ideas-principles
  - double-agent-principles
  - double-software-project
  - double-software-project-concepts
---

# Implementing Double as Software: Principles

Idea [Implementing Double as Software](./double-software-project.md)

## 1. Principle Synthesis Summary

A person in a shell and an external agent can use the same Double operations. A procedure can ask the agent for judgment while preserving the original task and the user's decisions. An integrated program remains traceable to its source and purpose through either interface.

The user chooses among applicable realizations and controls sensitive transfers. The execution environment enforces the limits of a launch, and evidence supports later review. Project adaptations enter shared releases through validation and approval.

## 2. Working Definition of Principle

A principle is a stable rule for judging future decisions. It guides choices across possible implementations while leaving specific requirements and designs to later work.

## 3. Core Principles

| Application in Double | Principles defined by the machines |
| --- | --- |
| §4.5 · Connect a program to its goal, plan, version, and checks. | [Plan Is Project, Algorithm Is Realization](../machine-of-goals/machine-of-goals-principles.md#Plan%20Is%20Project,%20Algorithm%20Is%20Realization), [Goal and Plan Must Not Be Separated](../machine-of-goals/machine-of-goals-principles.md#Goal%20and%20Plan%20Must%20Not%20Be%20Separated) |
| §4.5 · Confirm the goal and let the user select a realization. | [Automation Under User Control](../machine-of-goals/machine-of-goals-principles.md#Automation%20Under%20User%20Control), [Active Assistance Under Human Direction](../double-agent/double-agent-principles.md#Active%20Assistance%20Under%20Human%20Direction) |
| §§4.6–4.7 · Use stage records and plan dependencies to decide which steps can resume. | [Record a Realization at Its Start](../machine-of-goals/machine-of-goals-principles.md#Record%20a%20Realization%20at%20Its%20Start), [Plan as an Understandable Transition Graph](../machine-of-goals/machine-of-goals-principles.md#Plan%20as%20an%20Understandable%20Transition%20Graph), [Preserve Execution as Evidence and Documentation](../machine-of-goals/machine-of-goals-principles.md#Preserve%20Execution%20as%20Evidence%20and%20Documentation) |
| §4.10 · Record the action at its stage. Double also records why the action was allowed. | [Preserve Execution as Evidence and Documentation](../machine-of-goals/machine-of-goals-principles.md#Preserve%20Execution%20as%20Evidence%20and%20Documentation), [Automation Under User Control](../machine-of-goals/machine-of-goals-principles.md#Automation%20Under%20User%20Control) |
| §4.10 · Review machine changes before a shared release. | [Evolve Traceably](../machine-of-ideas/machine-of-ideas-principles.md#Principle:%20Evolve%20Traceably), [Reveal Findings Before Plan Agreement](../double-agent/double-agent-principles.md#Reveal%20Findings%20Before%20Plan%20Agreement), [Respect Local Choice and Public Foundations](../double-agent/double-agent-principles.md#Respect%20Local%20Choice%20and%20Public%20Foundations), [Separate Integration and Publication Decisions](../double-agent/double-agent-principles.md#Separate%20Integration%20and%20Publication%20Decisions) |

**Software-specific principles**

### Keep Machine Operations Consistent Across Interfaces

ID: `principle-domain-ownership`

#### Statement

Let the owning machine module define each operation. For the same project, inputs, and user authority, CLI and MCP must apply the same rules, permission checks, and result checks.

#### Derived From

- [Machine Operation](./double-software-project-concepts.md#Machine%20Operation), [Standalone and Composable Software Modules](./double-software-project-concepts.md#Standalone%20and%20Composable%20Software%20Modules), [Machine Module](./double-software-project-concepts.md#Machine%20Module), [Domain Continuity Across Environments](./double-software-project-concepts.md#Domain%20Continuity%20Across%20Environments), and [Context Assembly Through Machine-Owned Discovery](./double-software-project-concepts.md#Context%20Assembly%20Through%20Machine-Owned%20Discovery).
- Explicit in idea §§4.1–4.4 and 4.8. Stable behavior depends on machine ownership while integrations provide access.

#### Rationale

Changing a host or integration should preserve how Double interprets accumulated work.

#### Implications Without Implementation

- For project rules, both interfaces follow [Treat Project and Group Rules as Scoped Knowledge](../double-agent/double-agent-principles.md#Treat%20Project%20and%20Group%20Rules%20as%20Scoped%20Knowledge). The module resolves the applicable knowledge for the operation.
- When an operation returns concept or principle references, both interfaces use the identifiers defined by [Use Stable Addressable Units](../machine-of-ideas/machine-of-ideas-principles.md#Principle:%20Use%20Stable%20Addressable%20Units).
- Use the complete project-specific version within that project when both project and global versions are available.

#### Boundaries

CLI and MCP can present results differently. The project selects a module version as a whole. Within that version, the machine resolves each knowledge item according to its scope.

#### Anti-Patterns

- Reimplementing machine rules independently in every host integration.
- Mixing the behavior of two installed versions within one project.

#### Questions

None identified.

### Return Agent Reasoning to the Step That Requested It

ID: `principle-reasoning-callback`

#### Statement

When a procedure needs judgment, send the external agent a focused question with the relevant starting context and current evidence. Apply its answer only to the requesting step while the question and inputs still hold.

#### Derived From

- [Machine Operation](./double-software-project-concepts.md#Machine%20Operation), [Reasoning Callback](./double-software-project-concepts.md#Reasoning%20Callback), and [Stage Execution Record](../machine-of-goals/machine-of-goals-concepts.md#Stage%20Execution%20Record).
- Explicit in idea §§4.2, 4.6, 4.8, and 7.9. Double tracks the procedure while the external agent interprets the task in the user's conversation.

#### Rationale

Two reviews can involve the same concept cards and different intentions. The original request determines which distinction matters. An edit during the review can change the evidence behind the agent's answer.

#### Implications Without Implementation

- Preserve the task, project, relevant versions, decisions, and pending question across the exchange.
- Reassess a reply if the underlying artifact changed. Keep a pending question available when a shell invocation has no connected agent.
- Apply [Active Assistance Under Human Direction](../double-agent/double-agent-principles.md#Active%20Assistance%20Under%20Human%20Direction) to goal confirmation, selection, and approvals. If an idea review needs a human answer, follow [Ask and Integrate Open Questions](../machine-of-ideas/machine-of-ideas-principles.md#Principle:%20Ask%20and%20Integrate%20Open%20Questions) and return the decision to the active artifact.

#### Boundaries

For idea artifacts, [Preserve Source Context](../machine-of-ideas/machine-of-ideas-principles.md#Principle:%20Preserve%20Source%20Context) keeps the source visible. A callback also has to identify the exact pending question and check that its inputs still apply, even if the conversation resumes later.

#### Anti-Patterns

- Applying a late reply to the most recent operation simply because it concerns the same artifact.
- Treating an agent's recommendation as the user's approval.

#### Questions

None identified.

### Share Only What the Delegated Task Needs

ID: `principle-minimum-delegated-context`

#### Statement

Limit the information and authority given to an executor to what the delegated task needs. Apply the same limit to inputs, results, and metadata.

#### Derived From

- [Confidential Delegation](./double-software-project-concepts.md#Confidential%20Delegation) and [Scoped and Revocable Action Authority](./double-software-project-concepts.md#Scoped%20and%20Revocable%20Action%20Authority).
- Explicit in idea §§4.7 and 4.9. The scope of a delegated task sets the boundary for disclosure and authority.

#### Rationale

Double can preserve the broader goal in the starting context while giving the executor enough to produce the assigned result.

#### Implications Without Implementation

- Apply [Automation Under User Control](../machine-of-goals/machine-of-goals-principles.md#Automation%20Under%20User%20Control) to determine the actions the user has authorized. Give each executor only the subset needed for its task.
- Before sending sensitive information to a remote executor, tell the user what information is needed and why. Send it only after the user confirms.
- Review inputs, results, and metadata separately. A detail needed to verify a result locally may be unnecessary for the remote executor.

#### Boundaries

The current model accepts that an executor may infer parts of the broader goal from necessary details. Stronger confidentiality measures remain available for later consideration.

#### Anti-Patterns

- Passing the full goal context by default.
- Adding irrelevant project or user details to delegated inputs or metadata.

#### Questions

None identified.

### Enforce Isolation at the Point of Execution

ID: `principle-enforce-execution-boundaries`

#### Statement

Double enforces isolation and scoped authority for every launch it manages, whether local or remote. For a direct launch outside Double, the user and their execution environment are responsible for confidentiality and isolation. The script must warn the user and receive affirmative confirmation before doing its work.

#### Derived From

- [Execution Isolation and Mediated Effects](./double-software-project-concepts.md#Execution%20Isolation%20and%20Mediated%20Effects), [Scoped and Revocable Action Authority](./double-software-project-concepts.md#Scoped%20and%20Revocable%20Action%20Authority), and [Realization and Access Separation](./double-software-project-concepts.md#Realization%20and%20Access%20Separation).
- Explicit in idea §§4.7 and 4.9 and the user's clarification. The launch context determines who enforces the boundary.

#### Rationale

Isolation constrains the effects that code can produce. A warning makes the responsibility for a direct launch visible before the script acts.

#### Implications Without Implementation

- Apply the same isolation responsibility to local and remote launches managed by Double.
- Enforce the limits selected under [Automation Under User Control](../machine-of-goals/machine-of-goals-principles.md#Automation%20Under%20User%20Control) throughout a managed run, including any revocation. Keep the same limits when the caller switches interfaces.
- Stop a direct launch if the user declines or no affirmative confirmation is available.

#### Boundaries

Confirmation establishes consent. The execution environment must still prevent unauthorized effects, even if the program is compromised. The means of isolation and detection of direct launches remain open.

#### Anti-Patterns

- Treating provenance or export format as evidence of isolation.
- Starting a direct script's work before the user confirms.

#### Questions

None identified.

## 4. Trade-offs and Tensions

- A callback needs enough context for a sound judgment. [Limits on disclosure](#Share%20Only%20What%20the%20Delegated%20Task%20Needs) apply to the material shared with an external agent.
- A command can be available immediately after integration. [Automation Under User Control](../machine-of-goals/machine-of-goals-principles.md#Automation%20Under%20User%20Control) still applies to every invocation.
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

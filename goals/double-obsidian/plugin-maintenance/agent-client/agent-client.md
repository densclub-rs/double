---
id: agent-client
kind: goal-artifact
status: release-candidate
template-id: goal-template
project-id: double
produced-by: machine-of-goals/goal-formulation-agent
double-repository: https://github.com/densclub-rs/double
project-repository: https://github.com/densclub-rs/double
owner-id: densclub-rs
interaction-language: ru
artifact-language: en
parent-goal-id: plugin-maintenance
parent-goal-directory: goals/double-obsidian/plugin-maintenance
subgoal-directory: goals/double-obsidian/plugin-maintenance/agent-client
derived-from:
  - ../plugin-maintenance.md
---

# Goal: Use Project Skills from Obsidian

## 1. Summary

Run OpenCode or Codex in the Double vault through Agent Client. Parent: [Maintain Obsidian Plugins](../plugin-maintenance.md).

## 2. Subject of the Goal

A contributor working with a Double goal in Obsidian Desktop.

## 3. Motivation

Invoke the project's skills on a note without copying it into a separate agent session.

## 4. Current State

On 2026-12-19, Agent Client 0.13.3 was enabled in Double with OpenCode 2.5.1 as the default agent and automatic permission approval off. The open chat reported an initialized ACP session, and its process working directory matched the Double checkout. The owner [confirmed](../plugin-maintenance.md#User%20assessments) that the `machine-of-goals` check worked from the Obsidian chat.

On 2026-12-19, the Codex preset opened an initialized session in the checkout using `codex-acp` 2.16.1 and the existing Codex CLI ChatGPT login. The owner [confirmed](../plugin-maintenance.md#User%20assessments) that the `machine-of-goals` check worked in the Codex chat.

## 5. Target State

An Obsidian chat starts the selected agent in the checkout and can use the existing project skills on a mentioned note.

## 6. Success Criteria

- Agent Client is enabled in Double and can open sessions for both OpenCode and Codex.
- The user can mention the plugin maintenance goal, invoke `machine-of-goals`, see evidence of the skill call and verify the plan ID, branch and revision against the linked plan.
- The verification does not edit project documents.

## 7. Constraints

Keep permission prompts enabled and reuse the agents’ existing authentication. Do not copy skills or store credentials in the vault.

## 8. Resources

[OpenCode preset](https://rait-09.github.io/obsidian-agent-client/agent-setup/opencode.html) and the [sample plan](../plan.md).

## 9. Open Questions

None.

## 10. Boundaries / Non-Goals

OpenCode remains the default. Codex is an additional preset using its own ACP adapter.

## 11. Goals Artifacts

| Branch | Review revision | Plan |
| --- | --- | --- |
| opencode | 6 | [Connect OpenCode or Codex and verify a project skill](./plan.md) |

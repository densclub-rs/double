---
id: skillchat
kind: plan-model
style: precise-repr-plan
status: release-candidate
template-id: plan-model-template
project-id: double
produced-by: machine-of-goals/plan-synthesis-agent
double-repository: https://github.com/densclub-rs/double
project-repository: https://github.com/densclub-rs/double
interaction-language: ru
artifact-language: en
goal-id: agent-client
branch: opencode
plan-revision: 6
derived-from:
  - ./agent-client.md
---

# Plan: Use Project Skills from Obsidian / opencode

[Goal](./agent-client.md). Use Obsidian Desktop with a registered project vault, community plugins allowed and an authenticated installation of the selected agent. Preserve unrelated settings. Pause for user interaction if authentication is required.

| Stage | Type | Input | Output | Next |
| --- | --- | --- | --- | --- |
| [S01 Connect the agent](#S01%20Connect%20the%20agent) | ♾️ | Vault and executable | Selected agent chat in the checkout | S02 |
| [S02 Verify a skill](#S02%20Verify%20a%20skill) | ♾️ | Open chat and sample goal | Verified skill invocation and plan reference | Return to parent |

## S01 Connect the agent

### Input Conditions

Resolve the path reported by `obsidian vault=double vault info=path` and compare it with the checkout. For OpenCode, check that `opencode acp --help` succeeds. For Codex, check `codex login status`. Stop on a mismatch.

### Actions

1. Inspect the vault's community plugins. If Agent Client is absent, run `obsidian vault=double plugin:install id=agent-client enable`; if already installed but disabled, enable the existing copy.
2. For OpenCode, in Agent Client settings, select OpenCode as the default. Set the command to the path returned by `command -v opencode` (`/opt/homebrew/bin/opencode` on the tested machine), with the single argument `acp`. Leave automatic permission approval off.
3. For [Codex](https://rait-09.github.io/obsidian-agent-client/agent-setup/codex.html), install `@agentclientprotocol/codex-acp` with `npm install -g @agentclientprotocol/codex-acp` if absent. In the Codex preset, use the absolute path from `command -v codex-acp`, without arguments. With an existing CLI login, leave the API key empty. Select Codex for a new chat and keep OpenCode as the default.
4. Open the Agent Client chat in the project checkout, using **New chat in directory** if another directory is active.

### Output Conditions

Require `agent-client` in `.obsidian/community-plugins.json`. Compare the shared fields and the selected preset in `.obsidian/plugins/agent-client/data.json`. For the Double profile, OpenCode remains the default even when testing Codex. Replace each command placeholder with the resolved executable on the target machine. Match the argument array exactly.

```json
{
  "defaultAgentId": "opencode",
  "autoAllowPermissions": false,
  "presetAgents": {
    "opencode": {
      "enabled": true,
      "command": "<absolute path to opencode>",
      "args": [
        "acp"
      ]
    },
    "codex-acp": {
      "enabled": true,
      "command": "<absolute path to codex-acp>",
      "args": []
    }
  }
}
```

Verify that the selected agent has an initialized session and that the working directory of that session's ACP process resolves to the checkout. Continue to S02 only when both match.

## S02 Verify a skill

### Input Conditions

Use the connected chat for the agent being tested from S01 and the [maintenance goal](../plugin-maintenance.md).

### Actions

Mention the goal with `@` and ask: “Invoke `machine-of-goals` for this goal. Find its plan and report the plan ID, branch, revision and source path. Do not edit any files.”

### Output Conditions

Check that the chat shows the skill invocation and compare the reported fields with the [current plan](../plan.md). A plausible answer alone does not verify the skill. Record the result in the goal and the user's assessment in the [parent goal](../plugin-maintenance.md#User%20assessments).

After reporting the skill check result, remind the owner to describe this goal style: keep the current state in the goal and the repeatable setup steps and checks in the plan, without a separate realization directory.

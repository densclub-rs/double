---
id: double-agent-changelog
kind: knowledge-artifact
status: stable
produced-by: machine-of-knowledge/knowledge-extraction-agent
double-repository: https://github.com/densclub-rs/double
project-repository: https://github.com/densclub-rs/double
interaction-language: ru
artifact-language: en
type: static
access: free-of-charge
value-type: text
observed-at: 2026-12-20
ttl: one month
derived-from:
  - user-approved cross-machine style contract refactoring on 2026-11-23
  - .double-rules/double-agent/double-agent-version.md
  - knowledge/machine-version-and-changelog-locations/machine-version-and-changelog-locations.md
  - git history and local annotated machine tags inspected on 2026-10-28
---

# double-agent Changelog

## Description

Changes recorded for the `double-agent` module.

## Value

### 0.0.20 — 2026-12-20

- Discover official and personal styles by ID and preserve the active plan's style when routing work between machines.

### 0.0.19 — 2026-12-18

- Require one readable Markdown heading per section and verify incoming links after a rename. Leave HTML anchors and legacy URL aliases to site publication.

### 0.0.18 — 2026-12-04

- Create new local and collaborative working copies under the primary worktree's .double/drafts/ directory and resume existing sessions at their registered locations.
- Start new artifacts as drafts and check document maturity and project repository metadata during review.

### 0.0.17 — 2026-11-23

- Apply one global Markdown style without mixing defaults or replacement styles, while preserving role and mode obligations.
- Help create independently named personal styles and connect them through project rules.
- Reload styles at task boundaries and warn before automatically falling back to the default style.
- Preserve Double and project repository metadata in machine artifacts and exchange packages.

### 0.0.16-rc — 2026-11-19

- Specify GNU-style informational output for future shell exchange packages: brief help without arguments or with --help, and package identity/version with --version.
- Require informational modes to exit successfully without extraction, writes, installation, environment checks, network access or realization execution.
- Reuse existing manifest metadata for descriptions and optional public home-page links; show only supported actions for goal and idea packages.
- Add contract and metadata regression checks while keeping shell packaging explicitly unimplemented.

### 0.0.15-rc — 2026-11-16

- Add exchange package manifest and local goal registry contracts.
- Build and verify ZIP packages, inspect requirements, and install or update local goal realizations.
- Find installed goals by capability and ship the exchange tool and manifest schema with Double Agent.

### 0.0.14-rc — 2026-11-11

- Use Git by default for collaborative work and resolve the remote from the current clone.
- Store Git work settings as project knowledge and support participant branches or one shared synchronization branch.
- Define independent commit, push, and pull schedules, with reminders when a background executor is unavailable.

### 0.0.13-rc — 2026-11-10

- Add a Double Agent workflow for local and collaborative parallel work on ideas, goals, and knowledge.
- Show worktree and session state, flag potential overlap before handoff, and offer actions based on the observed state.
- Check and integrate selected contributions separately from pushing changes or preparing a release.

### 0.0.12 — 2026-11-04

- Assist with project work and route specialized tasks to the appropriate Double machine.
- Help create machine contracts from ideas, concepts and principles developed with Machine of Ideas.
- Review proposed machine changes against Double's foundations, the machine's own principles and other machines before plan approval.
- Present validation results with status indicators, findings and possible resolutions.
- Load applicable project and group knowledge from three directory levels.
- Prefer the nearest usable whole knowledge item and silently skip unusable rules.

### 0.0.11 — 2026-10-29

- Load project-owned common and machine-specific rules before planning or applying changes.
- Distribute the rules-loading protocol with Double Agent without including project rules in machine archives.
- Treat project rules as project facts, settings, conventions, versions and history.
- Resolve machine versions and changelogs from the project index, using default paths only when no project source exists.
- Stop on broken or conflicting sources and resolve release knowledge from the exact tagged tree.
- Require approval of the exact changelog entry before creating a release candidate.
- Use the approved entry for the annotated tag and complete GitHub release notes.
- Shorten Telegram announcements when needed and link to the complete release.
- Block publication when the changelog entry is missing, empty, ambiguous or inconsistent with the tag annotation.
- Require separate approval of the final publication and Telegram preview.

### 0.0.10 — 2026-10-28

- Load project-owned common and machine-specific rules from `.double-rules/` before planning or applying changes.
- Distribute the rules-loading protocol with the machine while preserving the project's own rules.

### 0.0.9 — 2026-10-22

- Add machine release preparation, readiness checks and validation of the exact tagged package.
- Use `git` and `gh` for repository and GitHub operations.
- Recommend release candidates and report readiness blockers through the responsible machine workflows.
- Require approval of the English tag annotation and generated Telegram preview before publication.
- Publish through GitHub Actions and verify release and Telegram delivery separately; development releases have no Telegram announcement.

## Notes


Pending changes for 0.0.13. The release date is pending.

- Add a Double Agent workflow for local and collaborative parallel work on ideas, goals, and knowledge.
- Show worktree and session state, surface possible overlap before handoff, and offer actions based on the observed state.
- Define selective integration of checked contributions and separate it from remote publication and release.

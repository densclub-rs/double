---
id: deploy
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
goal-id: github-pages
branch: actions
plan-revision: 5
derived-from:
  - ./github-pages.md
  - ../path-options.md
  - ../plan.md
---

# Plan: Publish the Double Garden on GitHub Pages / actions

## Conditions

### Initial State

Enter from [S02.3](../plan.md#S02.3:%20Publish%20on%20GitHub%20Pages) with a selected revision of `densclub-rs/double`, the [garden CLI](../../../scripts/double-garden/README.md) and access to GitHub Actions and Pages. Run shell commands from the repository root. Use the [shared build](../path-options.md#3.1%20Build%20from%20a%20generated%20content%20directory).

### Target State

Each push to `main` builds the exact pushed commit with the `warm` palette, verifies the static output under the project prefix and deploys that same output to [Double on Pages](https://densclub-rs.github.io/double/). A manual workflow dispatch can select either `warm` or the previous `cool` palette. The home page inline Graph View shows the full graph; subsection pages use depth 1. Published node colors mirror the Obsidian groups, including distinct goal-adjacent blue hues for concepts and principles and leaf green (`#78C98B`) for knowledge.

### Success Criteria

Meet the [hosted criteria](./github-pages.md#6.%20Success%20Criteria). Identify the deployed SHA, workflow run, artifact and URL. A successful upload alone does not establish a working site.

## Selection and Control Boundaries

Use GitHub Actions, without a generated branch. S01 uses a disposable clean checkout. S02 requires authorization to change Pages settings, commit the reviewed workflow and push to `main`. That push starts public deployment. Stop on a conflicting site, custom domain, environment restriction or unexpected remote change. Preserve unrelated work, repository policies and release workflows. Do not publish the vault, staging tree, toolchain or local journals.

## Stages

🔹 Occasional setup. ♾️ Recurring publication and verification.

| Stage | Type | Input | Output | Next |
| --- | --- | --- | --- | --- |
| [S01: Test a clean checkout](#S01:%20Test%20a%20clean%20checkout) | 🔹 | Selected main SHA | Verified build under `/double/` | S02 |
| [S02: Configure publication](#S02:%20Configure%20publication) | 🔹 | Build checks and permission | Pages source and workflow on main | S03 |
| [S03: Deploy the checked artifact](#S03:%20Deploy%20the%20checked%20artifact) | ♾️ | Main push | Deployment URL and commit | S04 |
| [S04: Verify the public site](#S04:%20Verify%20the%20public%20site) | ♾️ | Deployment and matching inventory | Live evidence | Parent S02.3 |

## S01: Test a clean checkout

### Input Conditions

#### S01-I01: Source and permissions

Run `git status --short --branch`, `gh api repos/densclub-rs/double/commits/main --jq .sha` and `gh repo view densclub-rs/double --json defaultBranchRef,viewerPermission`. Confirm the chosen revision. Inspect `gh api repos/densclub-rs/double/pages` and `gh api repos/densclub-rs/double --jq .has_pages`. Distinguish an absent site from an access failure.

### Actions

1. In a fresh temporary directory run `git clone https://github.com/densclub-rs/double.git checkout`, enter `checkout` and run `git checkout --detach <sha>` with the selected SHA. Verify `git rev-parse HEAD` and an empty `git status --porcelain`.
2. Use a compatible Node.js and npm runtime. Run `node scripts/double-garden/cli.mjs build --base-url https://densclub-rs.github.io/double/`. Record the automatically resolved latest stable Quartz release and commit. Never depend on untracked notes from the author's machine.
3. Serve `.quartz-public/site/` on loopback at `/double/` with Quartz-compatible extensionless routes. Reuse the `serve` helper from `scripts/double-garden/publish.mjs` in a CI verification command. Run `node scripts/double-garden/cli.mjs check --base-url http://127.0.0.1:8080/double/` against it, then stop the server. Compare canonical URLs with the public base independently.

### Output Conditions

#### S01-O01: Clean build

Require zero inventory, route, fragment, graph and media mismatches. Check the home article, README and plugin selection link. In a disposable output copy remove one referenced asset and require a nonzero check result. Discard that copy. Never deploy it.

### Transitions

Return failures to the responsible build or content step. Proceed to S02 only after a passing clean trial.

## S02: Configure publication

### Input Conditions

#### S02-I01: Authorized repository changes

Require S01 evidence, reviewed changes and permission to enable Pages and push. Recheck the remote head before publication.

### Actions

Create `.github/workflows/pages.yml` with a `push` trigger limited to `main` and a `workflow_dispatch` choice input for `warm` or `cool`. Automatic pushes use `warm`; manual dispatch uses the selected scheme, defaulting to `warm`. Use read-only repository access for the build. Run S03 checks before `actions/upload-pages-artifact`. Make deployment depend on a successful build, use the `github-pages` environment and grant `pages: write` and `id-token: write` only to the deployment job. Use `actions/deploy-pages` and expose its `page_url`. Serialize deployments in one concurrency group and recheck the branch head inside the group before deploying. Skip superseded commits, including old reruns.

Validate workflow syntax, dependencies, failure handling and stale-run behavior before pushing. In **Settings → Pages → Build and deployment → Source**, select **GitHub Actions** if not already configured. Confirm `gh api repos/densclub-rs/double/pages --jq .build_type` returns `workflow`. Push only the approved changes, including a visible documentation update that can be verified on the live site.

### Output Conditions

#### S02-O01: Publication trigger

Verify the remote SHA and use `gh run list --workflow pages.yml --commit <sha>` to identify its run. A missing run or unexpected source blocks publication.

### Transitions

Follow that run through S03. Repeat S02 only for authorized configuration changes.

## S03: Deploy the checked artifact

### Input Conditions

#### S03-I01: Exact candidate

Require `refs/heads/main` and a clean Actions checkout with `git rev-parse HEAD` equal to `GITHUB_SHA`. Read the actual Pages base URL and require the agreed project prefix.

### Actions

Repeat the S01 production build and positive checks on this SHA using the run's selected palette (`warm` on pushes). Retain the selected scheme, verified inventory and resolved toolchain details as run evidence outside the site. Upload only `.quartz-public/site/`. Deploy the artifact from this run without rebuilding. Check `gh run view <run-id> --json headSha,conclusion,jobs,url` and the Pages deployment record.

### Output Conditions

#### S03-O01: Deployment identity

Require a successful deployment for the selected SHA, a matching artifact and the expected URL. A failed build or superseded run must not deploy. If deployment fails, inspect the current public revision before retrying.

### Transitions

Continue to S04 only for the active deployment. On supersession, follow the newer main run instead.

## S04: Verify the public site

### Input Conditions

#### S04-I01: Matching evidence

Use the deployed URL, commit and checked build inventory from S03. Confirm the deployment has not changed during verification.

### Actions

Run `node scripts/double-garden/cli.mjs check --base-url https://densclub-rs.github.io/double/` from the matching build workspace. Compare the live content index and media with the checked artifact. Inspect draft exclusion by source identity; a folder listing at a former document URL is not the draft. Check that the approved edit is visible.

In a browser open the home page and confirm the selected palette and full graph. Open a subsection and confirm its inline and expanded graphs use depth 1, knowledge nodes are leaf green, the current page node is amber (gold for the `Double.md` root), and concept and principle nodes have distinct blue hues matching their Obsidian groups. Follow the [plugin selection example](../plugin-maintenance/plugin-maintenance.md#Plugin%20selection), compare entries and owner assessments with the selected commit, search for a published note and open a node from Graph View. Check local media and preserved external destinations.

### Output Conditions

#### S04-O01: Public acceptance

Report the SHA, run link, public URL, observed edit, inventory differences and browser results. Missing evidence remains unverified. A stale page or broken prefix fails acceptance even if Actions reports success.

### Transitions

Return evidence to [S02.3](../plan.md#S02.3:%20Publish%20on%20GitHub%20Pages). For failures identify the responsible stage and obtain permission before a corrective push or rollback. Repeat S03–S04 for each subsequent main push.

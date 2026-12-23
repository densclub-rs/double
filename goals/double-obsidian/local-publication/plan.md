---
id: preview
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
goal-id: local-publication
branch: quartz
plan-revision: 8
derived-from:
  - ./local-publication.md
  - ../path-options.md
  - ../plan.md
---

# Plan: Publish the Double Garden Locally / quartz

## Conditions

### Initial State

Enter from [S02.2](../plan.md#S02.2:%20Publish%20Locally) with a Double working tree. Run the commands below from `git rev-parse --show-toplevel`'s directory. The `garden` commands are deliverables to implement, not prerequisites for the first run.

### Target State

A contributor runs `node scripts/double-garden/cli.mjs preview` and opens `http://127.0.0.1:8080/` to review saved changes without committing. A separate `build` command produces the same static site for a configurable URL without starting a server. Both commands accept `--scheme warm|cool`; the default is `warm`.

### Graph and color schemes

The `cool` scheme preserves the earlier white-and-teal appearance (`light: #ffffff`, `secondary: #12776e`, `tertiary: #188e82`). The `warm` scheme is the current default, with an ivory background (`#fffaf4`), terracotta links (`#a85745`) and a clay accent (`#c07a4d`). Both schemes define coordinated light and dark palettes; their full token maps are maintained in [`colorSchemes`](../../../scripts/double-garden/publish.mjs). Selecting a scheme changes only the site palette, not graph depth, node categories or the amber current-page node.

Graph node categories mirror the Obsidian groups in [S01.3](../plan.md#S01.3:%20Filter%20and%20Color%20the%20Graph): `Double.md` is gold; goal artifacts blue and goal support muted blue; idea artifacts violet; concept artifacts blue (`#5B91CC`); principle artifacts light blue (`#8CB6DA`); other idea support lavender; knowledge leaf green (`#78C98B`); people terracotta. The focused current page remains amber, except `Double.md`, which keeps its gold root color.

### Success Criteria

Meet the [local success criteria](./local-publication.md#6.%20Success%20Criteria) with a source-to-site comparison and a browser check. A successful build alone is insufficient.

## Selection and Control Boundaries

Use the [generated content directory](../path-options.md#3.1%20Build%20from%20a%20generated%20content%20directory). Keep authoring files intact. Limit writes to the garden tooling, tests, usage instructions, generated directories and isolated fixtures. Do not change vault settings, push, configure Pages or deploy. Stop before overwriting unfamiliar files or changing the publication rules.

Start every `preview` and `build` at S01, then run S02 and S03 in order. Run S04 against that build. Only repeat after a requested edit, repair or new review.

## Stages

♾️ Recurring setup and review.

| Stage | Type | Input | Output | Next |
| --- | --- | --- | --- | --- |
| [S01: Refresh Quartz](#S01:%20Refresh%20Quartz) | ♾️ | Checkout and network | Latest stable Quartz release | S02 |
| [S02: Select content](#S02:%20Select%20content) | ♾️ | Working files | Staging tree and route map | S03 |
| [S03: Build and serve](#S03:%20Build%20and%20serve) | ♾️ | Staged content and base URL | Local site | S04 |
| [S04: Verify the garden](#S04:%20Verify%20the%20garden) | ♾️ | Site and source inventory | Comparison and browser evidence | Parent S02.2 |

## S01: Refresh Quartz

### Input Conditions

#### S01-I01: Runtime and access

Inspect `git status --short`, `node --version` and `npm --version`. Check Node.js and npm against the selected release’s engine requirements. Require permission to fetch Quartz and install dependencies locally. Stop if the runtime is unavailable or installation would require a global change.

### Actions

Implement `node scripts/double-garden/cli.mjs setup` using a project-local tool directory outside the content tree. Resolve the [latest stable Quartz release](https://github.com/jackyzha0/quartz/releases/latest) once per build, including local previews and CI. Report the tag and commit for that run. Reuse a verified matching checkout or fetch the new release and install its dependencies from its lockfile. Keep the same checkout throughout the run. Document setup, preview, rebuild, verification and shutdown in `scripts/double-garden/README.md`.

### Output Conditions

#### S01-O01: Reusable installation

Verify that the checkout matches the release resolved for this run. Test that an unchanged release needs no reinstall and a newer release replaces the cached one on the next build. Preserve source notes.

### Transitions

Continue to S02 on a verified setup. If release lookup, installation or compatibility checks fail, stop and report the cause rather than silently using an older release.

## S02: Select content

### Input Conditions

#### S02-I01: Publication inventory

Use the [parent constraints](../double-obsidian.md#7.%20Constraints). Enumerate tracked and non-ignored untracked files with `git ls-files -z --cached --others --exclude-standard`. Read existing regular files from disk, not the Git index. Reject symlink escapes. Never include the ignored local integration journal.

### Actions

Implement `node scripts/double-garden/cli.mjs stage`. Select `Double.md`, `README.md` and Markdown under `ideas/`, `goals/`, `knowledge/` and `people/` only when the file's own YAML `status` equals `release-candidate` or `stable`. Do not inherit a folder's status. Exclude missing status and drafts; report malformed metadata.

Recreate only tool-owned `.quartz-staging/` content. Publish `Double.md` at the root instead of generating a list of documents. Keep `README.md` available separately. Preserve other repository paths and copy only referenced eligible local media. Use the site navigation to reach every selected document. Map directory links to navigable indexes. Resolve headings to rendered anchors, preserving compatibility with encoded heading links. Keep external URLs unchanged. For excluded repository documents, preserve label and fragment but link to the GitHub source on `main`. Flag missing destinations, ambiguous headings and route collisions rather than guessing.

### Output Conditions

#### S02-O01: Exact selection

Compare staged documents with an independently enumerated source set, separating generated navigation from source pages. Require zero missing or unexpected documents. Test a draft parent with an eligible child, a directory link, a referenced image, an excluded target and an ignored stable note in a disposable fixture.

### Transitions

Fix selection and route errors before S03. If a source link needs editing, report the source and target for a separate decision.

## S03: Build and serve

### Input Conditions

#### S03-I01: Output and address

Require S02 and an available loopback port. Use `http://127.0.0.1:8080/` by default. If occupied, choose a free port with `--port` and use the printed URL in every check.

### Actions

Implement `node scripts/double-garden/cli.mjs build --base-url http://127.0.0.1:8080/` to stage and render into a clean, ignored `.quartz-public/`. Configure Quartz search and a visible, interactive Graph View on every page with a global graph control. On the `Double.md` home page, show the full graph (`depth: -1`). On other pages, limit both the inline graph and the expanded graph to one link level (`depth: 1`). Color graph nodes by the Double groups defined above, using frontmatter `kind` and root path; knowledge nodes use leaf green (`#78C98B`). Highlight the current page in amber (`#d97706`), except the gold `Double.md` root. Support `--scheme warm|cool` on both `preview` and `build`, defaulting to `warm`, with the two palettes defined above. Use a light, modern layout with readable typography, restrained colors and generous spacing. Keep the graph beside the article on wide screens and above it on narrow screens. Derive links and asset paths from the supplied URL, including its path prefix. Implement `preview` using that build and serve only its output on `127.0.0.1`. Print the URL. Stop with Ctrl+C and rerun `preview` after a saved edit.

### Output Conditions

#### S03-O01: Local response

From another terminal run `curl -fsS http://127.0.0.1:8080/` with the resolved URL. Require the Double article at the root, with no generated file list. Test a separate local build under `/double/` for prefix handling without deploying it.

### Transitions

Continue to S04 when the expected site responds. Return to S02 for content errors or repair the server and repeat S03 for routing failures.

## S04: Verify the garden

### Input Conditions

#### S04-I01: Matching build and working tree

Use the running preview and its source revision plus working-tree edits. Use a disposable copy for all intentional mutations. If the source changed after the build, rebuild before comparing.

### Actions

Implement `node scripts/double-garden/cli.mjs check --base-url http://127.0.0.1:8080/`. Crawl from home, compare reachable source routes, search entries and graph nodes with the independent eligible set, and check graph edges against resolved document links. Check each local destination, fragment and media response, including under the test prefix. Compare external destinations without requiring remote access.

Check the home article and Graph View on desktop and mobile, and check graph presence on every page. Confirm that the home graph is unlimited, subsection graphs use depth one, node colors match their frontmatter/path categories, and the current page's node is amber (gold for the root). In a browser follow the [plugin selection example](../plugin-maintenance/plugin-maintenance.md#Plugin%20selection), inspect its heading and open a note from the global graph. In the copy, add a unique text marker to that note without committing. Rebuild and reload, correct the marker and repeat. Change its status to `draft`, rebuild again and check the old route, search and graph. Restore the fixture or discard it.

### Output Conditions

#### S04-O01: Observable review

Require zero unexpected or missing documents, broken local targets, incorrect fragments and missing assets. Confirm the browser shows each saved edit in turn, the graph opens the intended page and the draft disappears from pages, search and graph. A stale route is a failure even if search hides it. Report the URL, counts, exceptions and observed browser behavior; leave checks without evidence unverified.

### Transitions

Repeat from S02 after a source or mapping correction and from S03 after a rendering fix. Stop the server after review unless the owner requests continued access. Return results to [S02.2](../plan.md#S02.2:%20Publish%20Locally) for verification. The [hosted subgoal](../github-pages/github-pages.md) can reuse the verified build separately.

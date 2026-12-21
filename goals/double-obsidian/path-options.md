---
id: double-obsidian-path-options
kind: path-options
status: release-candidate
template-id: path-options-template
project-id: double
owner-id: densclub-rs
produced-by: machine-of-goals/path-discovery-agent
double-repository: https://github.com/densclub-rs/double
project-repository: https://github.com/densclub-rs/double
interaction-language: ru
artifact-language: en
goal-id: double-obsidian
goal-artifact: ./double-obsidian.md
derived-from:
  - double-obsidian
---

# Path Options: Double in Obsidian

## 1. Source Goal

Contributors edit the repository in Obsidian and preview the garden locally. The [local publication](./local-publication/local-publication.md) subgoal serves the working tree for documentation review. The [GitHub Pages publication](./github-pages/github-pages.md) subgoal reuses the build for hosted delivery from main. The two root documents and eligible Markdown files under `ideas/`, `goals/`, `knowledge/`, and `people/` must be reachable, with working links, fragments, and graph navigation. Eligibility depends on each document's own status. [Source goal](./double-obsidian.md)

## 2. Discovery Scope

Mode is research. The repository already uses links to files, directories, heading fragments, explicit HTML anchors, and assets. For example, the README links to the goals directory, and Double.md embeds an image and links to the [contributors section](../../people/people.md) within the garden. These cases matter for both options. [README](../../README.md) · [Project overview](../../Double.md)

Quartz supports a graph backed by its content index. Its documented publication filters use draft or publish flags. Double needs an allowlist based on its existing status field. Quartz also documents asset selection and deployment of the generated site with GitHub Actions. These are design findings. Local builds and deployed routes still require verification. [Graph View](https://quartz.jzhao.xyz/features/graph-view) · [Private Pages](https://quartz.jzhao.xyz/features/private-pages) · [Hosting](https://quartz.jzhao.xyz/hosting)

## 3. Path Options

### 3.1 Build from a generated content directory

Included in the plan. Generate the Quartz input in `.quartz-staging/` at the repository root. Git ignores this directory. Each build starts with a clean directory, preserves repository-relative paths for eligible documents, and copies referenced assets. Resolve directory links to navigable garden indexes. Keep existing external URLs. For a relative link to a repository document outside the publication set, use its GitHub URL in the generated page, preserving the link label and any target fragment. External targets stay outside the generated pages and graph. Contributors continue editing the original files.

This requires a small selection and link-processing tool plus a Quartz environment refreshed to the latest stable release for each build shared by local preview and CI. A clean rebuild must remove pages that have become drafts. The main cost is maintaining the path mapping, particularly for fragments and directory links. The benefit is an inspectable set of inputs before Quartz builds its index. Both publication substages use this path: [local](./plan.md#S02.2:%20Publish%20Locally) and [GitHub Pages](./plan.md#S02.3:%20Publish%20on%20GitHub%20Pages). Report the resolved release for each build, use a configurable base URL, and compare the rendered pages, links, assets and graph with the eligible source inventory. Rebuild after a status change to check that stale pages disappear.

### 3.2 Filter the repository inside Quartz

Tool-based path, discovered. Use the repository as the content source and implement the path and status allowlist in the Quartz pipeline. Configure referenced assets and handle links to excluded destinations during rendering. Reuse Quartz's graph, content index, and site generator.

This avoids generating Markdown copies. It requires familiarity with Quartz filters and transforms, and tests that pages, assets, indexes, and graph data all respect the same selection. Plugin compatibility after upgrades is a maintenance cost. Keep as an alternative. Plan element: none.

## 4. Comparison

| Path | Fit | Cost | Risk and uncertainty | Expected value |
| --- | --- | --- | --- | --- |
| [Generated directory](#3.1%20Build%20from%20a%20generated%20content%20directory) | High | Moderate | Link rewriting may alter fragments or lose directory routes | The publication inputs can be inspected before rendering |
| [Quartz filter](#3.2%20Filter%20the%20repository%20inside%20Quartz) | High | Moderate to high | Filter ordering and asset handling need verification against the current release | A single source tree feeds the publishing pipeline directly |

Both paths need the same end-to-end check. Compare the eligible source inventory with the rendered pages, check every internal destination and fragment under the selected base path, and compare the graph's document nodes and connections with the published collection. Each publication subgoal applies these checks at its own URL.

### Publishing tool choice

Quartz is the first candidate for the local trial. Its global graph lets a reader explore the whole garden, and its static output fits both local serving and GitHub Pages. The selected [staging path](#3.1%20Build%20from%20a%20generated%20content%20directory) applies Double’s existing status rule before Quartz builds the graph. [Quartz graph views](https://quartz.jzhao.xyz/features/graph-view) · [Hosting](https://quartz.jzhao.xyz/hosting)

| Alternative | When to reconsider it | What to verify for Double |
| --- | --- | --- |
| Obsidian Digital Garden | Contributors want to export and preview notes directly from the desktop app. | Map `status` to the plugin’s `dg-publish` flag, check whether its per-note graph meets the whole-garden requirement, and verify a reproducible build from a clean checkout in CI. [Local export](https://docs.forestry.md/getting-started/02-commands/) · [Graph settings](https://docs.forestry.md/getting-started/03-note-settings/) |
| MkDocs | A structured project manual becomes the primary way readers use the documentation. | Local preview and GitHub Pages publishing are documented. Evaluate a graph extension against Double’s links and anchors. [MkDocs deployment and preview](https://www.mkdocs.org/user-guide/deploying-your-docs/) |
| Obsidian Publish | The project wants to select notes in Obsidian and use Obsidian’s managed hosting. | Revisit this option if the project’s requirement to deploy from main to its own Pages site changes. [Obsidian Publish](https://help.obsidian.md/publish) |

Base the final choice on the [local publication trial](./local-publication/local-publication.md). Preview an uncommitted edit, verify internal links and anchors across the eligible collection, and open documents from the global graph. In a disposable copy, change an eligible document to `draft`, rebuild, and check that its page, search entry and graph node disappear. A failure identifies the specific behavior to compare in another tool.

## 5. Rejected or Deferred Paths

Maintaining a second hand-edited vault would require contributors to synchronize the same documents twice. Both candidates keep the repository as the authoring source.

## 6. Open Questions

None.

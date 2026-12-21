---
id: local-double-garden
kind: knowledge-artifact
status: release-candidate
produced-by: machine-of-knowledge/knowledge-extraction-agent
double-repository: https://github.com/densclub-rs/double
project-repository: https://github.com/densclub-rs/double
interaction-language: ru
artifact-language: en
type: static
access: free-of-charge
value-type: text
observed-at: 2026-12-21
ttl: one year
derived-from:
  - user request to add project instructions for generating and running the local documentation garden
  - scripts/double-garden/README.md
  - goals/double-obsidian/local-publication/plan.md
---

# Local Double Garden

## Description

Project-wide instructions for generating, previewing and checking the local Double documentation garden.

## Value

Use the local garden when the owner asks to preview or inspect documentation as a rendered site. From the repository root, run:

```sh
node scripts/double-garden/cli.mjs preview
```

The command resolves the latest stable Quartz release, prepares the eligible working-tree documents, builds the site and serves it at `http://127.0.0.1:8080/`. Open the printed URL. If the default port is unavailable, choose another with `--port`, for example `preview --port 8081`. The command does not commit or deploy changes.

After editing a source document, stop the server with Ctrl+C, rerun `preview` and reload the page. Preview is not a watch process.

To prepare Quartz dependencies without starting the site, run `node scripts/double-garden/cli.mjs setup`. To create static output only, run `node scripts/double-garden/cli.mjs build --base-url <URL>`. The base URL must match where the site will be served; use the local URL for local verification. While a build is available at that URL, check it with `node scripts/double-garden/cli.mjs check --base-url <URL>`.

The garden uses the current working tree, but publishes only eligible documents. Keep authoring changes in their source files. `.dist/garden/`, `.quartz-staging/` and `.quartz-public/` are disposable, ignored build data; do not edit or commit them. For exact prerequisites, route behavior, checks and troubleshooting, follow the [Double garden CLI guide](../../scripts/double-garden/README.md).

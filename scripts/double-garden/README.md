# Local garden

From the Double checkout root, with Git, Node.js, npm and network access:

```sh
node scripts/double-garden/cli.mjs setup
```

Setup resolves the latest stable GitHub release of Quartz and reports its tag,
commit and runtime versions. It installs dependencies from the release lockfile
with strict engine checks. If the runtime is incompatible, select a compatible
Node.js and npm locally and rerun setup. A failed lookup stops the run.

The ignored `.dist/garden/` stores separate checkouts by commit, runtime and
platform. Repeating setup reuses a matching installation. If setup reports
local edits or missing dependencies, inspect the reported checkout and move
it aside before retrying. No authoring notes are copied during setup.

## Stage working-tree content

Run `node scripts/double-garden/cli.mjs stage` from the checkout root. It checks for
the latest Quartz release, then prepares `.quartz-staging/content/` and a
separate `.quartz-staging/routes.json` inventory. This directory is disposable;
keep edits in the original notes. Only `stable` and `release-candidate` notes
in the selected roots qualify. A rejected link or invalid status header stops
the run before replacing the previous tree. Do not serve a failed build.

## Preview the garden

`Double.md` is the home article (`index.md` in staging). `README.md` stays at
`/readme`. Quartz renders folder navigation and the interactive graph. The
responsive theme lives in `scripts/double-garden/garden.css`.
Graph nodes use the Obsidian path/`kind` palette: concepts and principles are
separate blue shades, while the current page remains amber and `Double.md` gold.

Choose a palette with `--scheme warm` or `--scheme cool` on `preview` and
`build`. The default is `warm`. `warm` is the current ivory-and-terracotta
palette; `cool` restores the earlier white-and-teal palette. The same choice
sets both light and dark mode. The Pages workflow uses `warm` for automatic
pushes and offers both palettes for a manual publication.

Both `preview` and `build` run setup and staging first. The static files are in
`.quartz-public/site/`. Only this directory is served. Quartz scans a disposable
Git boundary in staging to avoid inheriting the checkout's staging exclusion.

1. Run `node scripts/double-garden/cli.mjs preview` and open `http://127.0.0.1:8080/`.
   If that port is occupied, use `preview --port 8081` and the printed URL.
2. After saving an edit, stop the server with Ctrl+C, rerun `preview` and reload.
3. In a second terminal run `node scripts/double-garden/cli.mjs check --base-url http://127.0.0.1:8080/`
   using the actual URL. Run against the same checkout immediately after building.
   The checker compares eligible source paths, reachable documents, Quartz's
   shared search and graph index, article links, fragments and media. It reports
   generated navigation separately. A folder index can occupy a former note's
   URL. Check the indexed source path and rendered text, not just HTTP status.
   Follow [S04](../../goals/double-obsidian/local-publication/plan.md#S04:%20Verify%20the%20garden)
   for the browser and working-tree edit checks.
4. Stop the server with Ctrl+C. For static output alone use
   `node scripts/double-garden/cli.mjs build --base-url http://127.0.0.1:8080/double/`.
   Serve the resulting directory at the matching prefix. A build replaces the
   previous site, so stop an active preview before switching base URLs.

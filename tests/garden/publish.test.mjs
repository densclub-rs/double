import test from "node:test"
import assert from "node:assert/strict"
import { mkdtempSync, mkdirSync, rmSync, writeFileSync } from "node:fs"
import { tmpdir } from "node:os"
import { join } from "node:path"
import {
  addGraphCategories, applyColorScheme, colorSchemes, expandHomeGraph, graphCategory, patchGraphScript, setGraphDepth,
} from "../../scripts/double-garden/publish.mjs"

test("selects named palettes for both light and dark mode and rejects unknown names", () => {
  const colors = { lightMode: {}, darkMode: {} }
  applyColorScheme(colors, "warm")
  assert.deepEqual(colors.lightMode, colorSchemes.warm.lightMode)
  assert.deepEqual(colors.darkMode, colorSchemes.warm.darkMode)
  applyColorScheme(colors, "cool")
  assert.deepEqual(colors.lightMode, colorSchemes.cool.lightMode)
  assert.deepEqual(colors.darkMode, colorSchemes.cool.darkMode)
  assert.throws(() => applyColorScheme(colors, "unknown"), /choose warm or cool/)
})

test("classifies graph nodes from root path and frontmatter kind", () => {
  assert.equal(graphCategory("index.md"), "double")
  assert.equal(graphCategory("goals/example.md", "goal-artifact"), "goal")
  assert.equal(graphCategory("goals/example/plan.md", "plan-model"), "goalSupport")
  assert.equal(graphCategory("ideas/example.md", "idea-artifact"), "idea")
  assert.equal(graphCategory("ideas/example/concept.md", "concept-artifact"), "concept")
  assert.equal(graphCategory("ideas/example/principles.md", "principle-artifact"), "principle")
  assert.equal(graphCategory("knowledge/example.md", "knowledge-artifact"), "knowledge")
  assert.equal(graphCategory("people/example.md"), "people")
  assert.equal(graphCategory("README.md"), undefined)
})

test("adds graph categories to Quartz content-index records", t => {
  const root = mkdtempSync(join(tmpdir(), "garden-graph-category-"))
  t.after(() => rmSync(root, { recursive: true, force: true }))
  mkdirSync(join(root, "goals"))
  mkdirSync(join(root, "ideas"))
  writeFileSync(join(root, "goals/example.md"), "---\nkind: goal-artifact\n---\n# Goal")
  writeFileSync(join(root, "ideas/example.md"), "---\nkind: idea-artifact\n---\n# Idea")
  const index = {
    goal: { filePath: "goals/example.md" },
    idea: { filePath: "ideas/example.md" },
    folder: { filePath: "goals/example/index.md" },
    readme: { filePath: "README.md" },
  }
  const result = addGraphCategories(index, root, {
    parse: text => ({ kind: text.match(/^kind: (.+)$/m)?.[1] }),
  })
  assert.equal(result.goal.gardenGraphCategory, "goal")
  assert.equal(result.idea.gardenGraphCategory, "idea")
  assert.equal(result.folder.gardenGraphCategory, "goalSupport")
  assert.equal(result.readme.gardenGraphCategory, undefined)
})

test("patches the Quartz node color selector and fails closed on upstream changes", () => {
  const source = 'var r={node:"color-fill",focused:"color-fill-focused",tag:"color-fill-tag",line:"color-line",lineHighlight:"color-line-highlight",text:"color-text"};function ct(D){var _=D.id===g;return _?it:D.id.startsWith("tags/")?at:G.has(D.id)?st:ot}'
  const result = patchGraphScript(source)
  assert.match(result, /goalSupport:"color-fill-goal-support"/)
  assert.match(result, /concept:"color-fill-concept",principle:"color-fill-principle"/)
  assert.match(result, /nu\.get\(D\.id\)/)
  assert.throws(() => patchGraphScript("changed upstream"), /Unexpected Quartz Graph script/)
})

test("keeps the homepage inline graph unlimited", () => {
  const html = `<div class="graph-container" data-cfg="{&quot;depth&quot;:2,&quot;drag&quot;:true}"></div>
    <div class="global-graph-container" data-cfg="{&quot;depth&quot;:-1}"></div>`
  const result = expandHomeGraph(html)
  assert.match(result, /class="graph-container" data-cfg="\{&quot;depth&quot;:-1,&quot;drag&quot;:true\}"/)
  assert.match(result, /class="global-graph-container" data-cfg="\{&quot;depth&quot;:-1\}"/)
  assert.throws(() => expandHomeGraph("<html></html>"), /Missing graph-container Graph View/)
})

test("limits the global graph on documentation pages without changing the inline graph", () => {
  const html = `<div class="graph-container" data-cfg="{&quot;depth&quot;:1}"></div>
    <div class="global-graph-container" data-cfg="{&quot;depth&quot;:-1,&quot;drag&quot;:true}"></div>`
  const result = setGraphDepth(html, "global-graph-container", 1)
  assert.match(result, /class="graph-container" data-cfg="\{&quot;depth&quot;:1\}"/)
  assert.match(result, /class="global-graph-container" data-cfg="\{&quot;depth&quot;:1,&quot;drag&quot;:true\}"/)
  assert.throws(() => setGraphDepth("<html></html>", "global-graph-container", 1),
    /Missing global-graph-container Graph View/)
})

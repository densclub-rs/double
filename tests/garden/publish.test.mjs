import test from "node:test"
import assert from "node:assert/strict"
import { applyColorScheme, colorSchemes, expandHomeGraph, setGraphDepth } from "../../scripts/double-garden/publish.mjs"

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

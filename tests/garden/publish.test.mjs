import test from "node:test"
import assert from "node:assert/strict"
import { expandHomeGraph } from "../../scripts/double-garden/publish.mjs"

test("expands only the inline homepage graph, preserving the global modal configuration", () => {
  const html = `<div class="graph-container" data-cfg="{&quot;depth&quot;:2,&quot;drag&quot;:true}"></div>
    <div class="global-graph-container" data-cfg="{&quot;depth&quot;:-1}"></div>`
  const result = expandHomeGraph(html)
  assert.match(result, /class="graph-container" data-cfg="\{&quot;depth&quot;:-1,&quot;drag&quot;:true\}"/)
  assert.match(result, /class="global-graph-container" data-cfg="\{&quot;depth&quot;:-1\}"/)
  assert.throws(() => expandHomeGraph("<html></html>"), /Missing homepage Graph View/)
})

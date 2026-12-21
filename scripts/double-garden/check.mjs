import { execFileSync } from "node:child_process"
import { createRequire } from "node:module"
import { existsSync, lstatSync, readFileSync, readdirSync } from "node:fs"
import { join, posix } from "node:path"
import { graphCategory } from "./publish.mjs"

const read = path => readFileSync(path, "utf8")
const route = slug => slug.replace(/(^|\/)index$/, "$1")
function walk(node, visit, article = false, navigation = false) {
  if (node.tagName === "article") article = true
  if (node.attrs?.some(a => a.name === "class" && /(?:garden-nav|page-listing)/.test(a.value))) navigation = true
  visit(node, article, navigation)
  for (const child of node.childNodes ?? node.children ?? []) walk(child, visit, article, navigation)
}

export async function check(root, base) {
  if (!base.pathname.endsWith("/")) base.pathname += "/"
  const tools = join(root, ".dist/garden")
  const record = join(root, ".quartz-public/toolchain")
  const cache = existsSync(record) ? read(record) : readdirSync(tools).find(name => existsSync(join(tools, name, ".git/garden-ready")))
  if (!/^[a-f0-9]{40}-[\w.-]+$/.test(cache)) throw new Error("Build the garden before checking")
  const require = createRequire(join(tools, cache, "package.json"))
  const { parse } = require("parse5")
  const yaml = require("yaml")
  const { fromMarkdown } = require("mdast-util-from-markdown")
  const stage = join(root, ".quartz-staging")
  const map = JSON.parse(read(join(stage, "routes.json")))
  const routes = new Map(Object.entries(map.routes).map(([slug, file]) => [file, route(slug)]))
  const errors = new Set()
  const expect = (ok, message) => { if (!ok) errors.add(message) }
  const files = execFileSync("git", ["ls-files", "-z", "--others", "--cached", "--exclude-standard",
    "--", "Double.md", "README.md", "ideas", "goals", "knowledge", "people"], { cwd: root, encoding: "utf8" })
  const sources = new Map()
  for (const file of files.split("\0")) {
    const path = join(root, file)
    if (!file.endsWith(".md") || !lstatSync(path, { throwIfNoEntry: false })?.isFile()) continue
    const text = read(path)
    const header = text.match(/^---\r?\n([\s\S]*?)\r?\n---(?:\r?\n|$)/)
    if (!header || !["stable", "release-candidate"].includes(yaml.parse(header[1])?.status)) continue
    sources.set(file, text)
    expect(map.documents.includes(file), `Not staged: ${file}`)
  }
  for (const file of map.documents) expect(sources.has(file), `Unexpected staged document: ${file}`)

  async function get(path) {
    const url = new URL(path, base)
    if (!url.href.startsWith(base.href)) throw new Error(`Outside base: ${url}`)
    const response = await fetch(url, { redirect: "manual", signal: AbortSignal.timeout(15000) })
    if (response.status !== 200) throw new Error(`${response.status} ${url}`)
    return response
  }
  const index = await (await get("static/contentIndex.json")).json()
  expect(index.index?.filePath === "index.md" && map.routes.index === "Double.md", "Double.md must be the home page")
  if (index.index) index.index.filePath = "Double.md"
  const nodes = new Map(Object.entries(index).map(([slug, item]) => [route(slug), item]))
  const nav = new Set()
  for (const [path, item] of nodes) {
    const sourcePath = item.filePath === "index.md" ? "Double.md" : item.filePath
    const sourceText = sources.get(sourcePath)
    const header = sourceText && /^---\r?\n([\s\S]*?)\r?\n---(?:\r?\n|$)/.exec(sourceText)
    const kind = header ? yaml.parse(header[1])?.kind : undefined
    expect(item.gardenGraphCategory === graphCategory(sourcePath, kind), `Wrong graph category: ${sourcePath}`)
    if (sources.has(item.filePath)) {
      expect(routes.get(item.filePath) === path, `Wrong indexed route: ${item.filePath}`)
    } else if (map.indexes.includes(item.filePath) || (item.filePath.endsWith("/index.md") &&
        !item.content?.trim() && (path === "tags/" || [...routes.values()].some(r => r.startsWith(path) && r !== path)))) {
      nav.add(path)
    } else errors.add(`Unexpected index entry: ${path} (${item.filePath})`)
  }
  const pending = new Set([""]), ids = new Map(), fragments = [], media = new Set()
  let edges = 0, external = 0
  for (const path of pending) {
    const page = new URL(path, base)
    const anchors = new Set(), links = new Set(), outside = new Set()
    ids.set(path, anchors)
    const item = nodes.get(path)
    if (!item) { errors.add(`Not indexed: ${path}`); continue }
    const html = await (await get(path)).text()
    expect(html.includes("global-graph-icon") && html.includes('class="graph-container"'), `Graph missing: ${path}`)
    walk(parse(html), (node, article, navigation) => {
      const attrs = Object.fromEntries((node.attrs ?? []).map(a => [a.name, a.value]))
      if (attrs.id) anchors.add(attrs.id)
      if (navigation && attrs.href) {
        const dest = new URL(attrs.href, page)
        if (dest.href.startsWith(base.href)) pending.add(decodeURIComponent(dest.pathname.slice(base.pathname.length)))
      }
      if (!article) return
      const raw = node.tagName === "a" ? attrs.href : attrs.src
      if (!raw) return
      const url = new URL(raw, page)
      // Quartz keeps explicitly external URLs outside its graph even on their own host.
      if (url.origin !== base.origin || (/^https?:\/\//i.test(raw) && attrs.class?.split(/\s+/).includes("external"))) {
        outside.add(url.href)
        return
      }
      if (!url.pathname.startsWith(base.pathname)) { errors.add(`${path}: outside base ${raw}`); return }
      const dest = decodeURIComponent(url.pathname.slice(base.pathname.length))
      if (nodes.has(dest)) {
        pending.add(dest)
        if (!raw.startsWith("#")) links.add(dest)
        if (url.hash) fragments.push([path, dest, decodeURIComponent(url.hash.slice(1))])
      } else media.add(dest)
    })
    const graph = new Set(item.links.map(link => link === "/" ? "" : link).filter(link => nodes.has(link)))
    edges += graph.size
    for (const link of links) expect(graph.has(link), `Missing graph edge: ${path} -> ${link}`)
    for (const link of graph) expect(links.has(link), `Unexpected graph edge: ${path} -> ${link}`)
    if (nav.has(path) || !routes.has(item.filePath)) continue
    const file = item.filePath
    const text = read(join(stage, "content", file === "Double.md" ? "index.md" : file)).replace(/^---\r?\n[\s\S]*?\r?\n---\r?\n/, "")
    walk(fromMarkdown(text), node => {
      const raw = node.url
      if (!raw || raw.startsWith("#")) return
      if (/^https?:\/\//i.test(raw)) {
        external++
        expect(outside.has(new URL(raw).href), `${file}: changed external link ${raw}`)
        return
      }
      if (/^\w+:/.test(raw)) return
      const target = posix.join(posix.dirname(file), decodeURIComponent(raw.split(/[?#]/)[0]))
      const expected = routes.get(target === "index.md" ? "Double.md" : target)
      if (target.endsWith(".md")) expect(links.has(expected), `${file}: missing rendered link to ${target}`)
    })
  }
  for (const file of sources.keys()) {
    const path = routes.get(file)
    expect(nodes.get(path)?.filePath === file, `Missing search/graph entry: ${file}`)
    expect(pending.has(path), `Unreachable from home: ${file}`)
  }
  for (const [from, target, id] of fragments) {
    expect(ids.get(target)?.has(id), `${from}: missing ${target}#${id}`)
  }
  for (const file of map.assets) expect(media.has(routes.get(file)), `Unreferenced asset: ${file}`)
  for (const dest of media) {
    const response = await get(dest)
    const body = Buffer.from(await response.arrayBuffer())
    expect(body.length && !response.headers.get("content-type")?.includes("text/html"), `Invalid media: ${dest}`)
    if (map.assets.includes(map.routes[dest])) expect(body.equals(readFileSync(join(root, map.routes[dest]))), `Changed asset: ${dest}`)
  }
  console.log(`${base.href}: ${sources.size} documents, ${nav.size} navigation entries, ${edges} graph edges, ${fragments.length} fragments, ${external} external links, ${media.size} media`)
  if (errors.size) throw new Error(`${errors.size} discrepancies:\n${[...errors].join("\n")}`)
}

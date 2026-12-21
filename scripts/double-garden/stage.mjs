import { execFileSync } from "node:child_process"
import { copyFileSync, lstatSync, mkdirSync, mkdtempSync, readFileSync, realpathSync, renameSync, rmSync, writeFileSync } from "node:fs"
import { createRequire } from "node:module"
import { join, posix } from "node:path"
import { pathToFileURL } from "node:url"

const source = /^(Double\.md|README\.md|(?:ideas|goals|knowledge|people)\/.+\.md)$/
const media = /\.(png|jpe?g|webp|gif|svg|avif|pdf|mp[34]|webm|ogg|wav)$/i
const encode = path => path.split("/").map(encodeURIComponent).join("/")
const marker = "Double garden staging\n"
const stat = path => lstatSync(path, { throwIfNoEntry: false })

function inventory(root) {
  const names = execFileSync("git", ["ls-files", "-z", "--cached", "--others", "--exclude-standard"],
    { cwd: root, encoding: "utf8", maxBuffer: 32 * 1024 * 1024 })
  const files = new Set()
  for (const name of names.split("\0").filter(Boolean)) {
    const file = join(root, name)
    if (!stat(file)?.isFile()) continue
    if (realpathSync(file) !== file) throw new Error(`Unexpected path through a link: ${name}`)
    files.add(name)
  }
  return files
}

function walk(node, visit) {
  visit(node)
  for (const child of node.children ?? []) walk(child, visit)
}

function parseNote(text, yaml, fromMarkdown, toString, HeadingSlugger) {
  if (!/^---\r?\n/.test(text)) return
  const header = /^---\r?\n([\s\S]*?)^---[ \t]*\r?$\n?/m.exec(text)
  if (!header) throw new Error("Unclosed frontmatter")
  const meta = yaml.parse(header[1])
  if (!["stable", "release-candidate"].includes(meta?.status)) return
  // Older notes include an explicit anchor directly before the same heading.
  const body = text.slice(header[0].length).replace(
    /^<a id="([^"]+)"><\/a>\r?\n(?:\r?\n)?(?=#+ (.+)$)/gm,
    (raw, id, title) => new HeadingSlugger().slug(title) === id ? "" : raw,
  )
  const links = [], headings = [], slugger = new HeadingSlugger()
  walk(fromMarkdown(body), node => {
    if (node.type === "html") {
      for (const [, id] of node.value.matchAll(/<a\s+id=["']([^"']+)["']/gi)) headings.push({ id })
    }
    if (node.type === "heading") {
      const title = toString(node)
      const legacy = title.replace(/ — \d{4}-\d{2}-\d{2}$/, "").replace(/^\d+\.\d+\. Path: /, "")
      headings.push({ title, id: slugger.slug(title), alias: legacy !== title && new HeadingSlugger().slug(legacy) })
    }
    if (["link", "image", "definition"].includes(node.type)) links.push(node)
  })
  const alias = typeof meta.id === "string" && /^[a-z0-9-]+$/.test(meta.id) &&
    !headings.some(h => h.id === meta.id) ? meta.id : null
  if (alias) headings.push({ id: alias })
  return { header: header[0], body, links, headings, alias }
}

function rewrite(note, destination) {
  const edits = []
  for (const node of note.links) {
    const url = node.url
    if (!url || /^(?:[a-z][a-z0-9+.-]*:|\/\/)/i.test(url)) continue
    const replacement = destination(url)
    if (replacement === url) continue
    const { start, end } = node.position
    const raw = note.body.slice(start.offset, end.offset)
    const at = raw.indexOf(url, node.type === "definition" ? raw.indexOf(":") + 1 : raw.lastIndexOf("](") + 2)
    if (at < 0) throw new Error(`Cannot safely rewrite ${url}`)
    edits.push({ offset: start.offset + at, url, replacement })
  }
  let body = note.body
  for (const { offset, url, replacement } of edits.reverse()) {
    body = body.slice(0, offset) + replacement + body.slice(offset + url.length)
  }
  return note.header + (note.alias ? `\n<a id="${note.alias}"></a>\n\n` : "") + body
}

export async function stage(base, quartz) {
  const root = realpathSync(base)
  const require = createRequire(join(quartz, "package.json"))
  const yaml = require("yaml")
  const { fromMarkdown } = require("mdast-util-from-markdown")
  const { toString } = require("mdast-util-to-string")
  const { HeadingSlugger, slugifyFilePath } = await import(pathToFileURL(join(quartz, "node_modules/@quartz-community/utils/dist/index.js")))
  const files = inventory(root)
  const notes = new Map(), routes = new Map(), assets = new Set(), indexes = new Set()
  const staged = path => path === "Double.md" ? "index.md" : path
  const errors = []
  function register(path) {
    const slug = slugifyFilePath(staged(path))
    if (routes.has(slug)) throw new Error(`Route collision: ${routes.get(slug)} and ${path}`)
    routes.set(slug, path)
  }
  for (const name of files) {
    if (!source.test(name)) continue
    try {
      const note = parseNote(readFileSync(join(root, name), "utf8"), yaml, fromMarkdown, toString, HeadingSlugger)
      if (note) {
        register(name)
        notes.set(name, note)
      }
    } catch (error) {
      errors.push(`${name}: ${error.message}`)
    }
  }
  if (!notes.has("Double.md")) throw new Error("Double.md must be eligible for the home page")
  const pages = new Map()
  for (const [name, note] of notes) {
    const dir = posix.dirname(name)
    const local = target => encode(posix.relative(dir, staged(target)))
    try {
      pages.set(staged(name), rewrite(note, url => {
        const [, path, query = "", fragment = ""] = /^([^?#]*)(\?[^#]*)?(#.*)?$/.exec(url)
        const decoded = decodeURIComponent(path)
        let target = path ? posix.join(decoded.startsWith("/") ? "." : dir, decoded).replace(/\/$/, "") : name
        if (target === ".." || target.startsWith("../") || target.includes("\\")) throw new Error(`Outside repository: ${url}`)
        if (!files.has(target)) {
          const prefix = target === "." ? "" : `${target}/`
          if (![...notes.keys()].some(key => key.startsWith(prefix))) {
            if ([...files].some(key => key.startsWith(prefix))) {
              return `https://github.com/densclub-rs/double/tree/main/${encode(target)}${query}${fragment}`
            }
            throw new Error(`Missing destination: ${url}`)
          }
          const index = prefix + "index.md"
          target = routes.get(slugifyFilePath(index)) ?? index
          if (!notes.has(target)) indexes.add(target)
        }
        if (media.test(target)) {
          assets.add(target)
          return local(target) + query + fragment
        }
        if (!notes.has(target) && !indexes.has(target)) {
          return `https://github.com/densclub-rs/double/blob/main/${encode(target)}${query}${fragment}`
        }
        let anchor = fragment
        if (fragment.length > 1) {
          const text = decodeURIComponent(fragment.slice(1))
          const headings = notes.get(target)?.headings ?? []
          let matches = headings.filter(h => h.title === text || h.id === text)
          if (!matches.length) matches = headings.filter(h => h.alias === text)
          if (matches.length !== 1) throw new Error(`${matches.length ? "Ambiguous" : "Missing"} heading: ${url}`)
          anchor = "#" + matches[0].id
        }
        return (path ? local(target) : "") + query + anchor
      }))
    } catch (error) {
      errors.push(`${name}: ${error.message}`)
    }
  }
  if (errors.length) throw new Error(errors.join("\n"))
  if (!/^title:/m.test(notes.get("Double.md").header)) {
    pages.set("index.md", pages.get("index.md").replace(/^---\r?\n/, "---\ntitle: Double\n"))
  }
  for (const name of indexes) {
    register(name)
    const dir = posix.dirname(name)
    // Quartz supplies the folder navigation. Avoid a second list of source paths.
    pages.set(name, `---\ntitle: ${JSON.stringify(posix.basename(dir))}\n---\n`)
  }
  for (const name of assets) register(name)
  const map = { documents: [...notes.keys()], indexes: [...indexes], assets: [...assets], routes: Object.fromEntries(routes) }
  const output = join(root, ".quartz-staging")
  if (stat(output) && (!stat(output).isDirectory() || !stat(join(output, ".owner"))?.isFile() ||
      readFileSync(join(output, ".owner"), "utf8") !== marker)) throw new Error(`Unrecognized staging directory: ${output}`)
  const temp = mkdtempSync(join(root, ".quartz-staging-"))
  try {
    writeFileSync(join(temp, ".owner"), marker)
    writeFileSync(join(temp, "routes.json"), JSON.stringify(map, null, 2))
    for (const name of [...pages.keys(), ...assets]) {
      const path = join(temp, "content", name)
      mkdirSync(posix.dirname(path), { recursive: true })
      if (assets.has(name)) copyFileSync(join(root, name), path)
      else writeFileSync(path, pages.get(name))
    }
    rmSync(output, { recursive: true, force: true })
    renameSync(temp, output)
  } finally {
    rmSync(temp, { recursive: true, force: true })
  }
  console.log(`Staged ${notes.size} documents, ${indexes.size} indexes and ${assets.size} assets`)
  return map
}

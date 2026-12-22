import { spawn } from "node:child_process"
import { readFileSync } from "node:fs"
import { createRequire } from "node:module"
import { join } from "node:path"
import { fileURLToPath } from "node:url"
import { serve } from "./publish.mjs"

const root = fileURLToPath(new URL("../../", import.meta.url))
const read = file => readFileSync(join(root, ".quartz-public", file), "utf8")
const toolchain = read("toolchain")
if (!/^[a-f0-9]{40}-[\w.-]+$/.test(toolchain)) throw new Error("Invalid Quartz toolchain")
const quartz = join(root, ".dist/garden", toolchain)
const { parse } = createRequire(join(quartz, "package.json"))("parse5")
const base = new URL("https://densclub-rs.github.io/double/")
const index = JSON.parse(read("site/static/contentIndex.json"))
for (const slug of Object.keys(index)) {
  const page = parse(read(`site/${slug}.html`))
  const head = page.childNodes.find(n => n.tagName === "html").childNodes.find(n => n.tagName === "head")
  if (slug === "index") {
    const meta = head.childNodes.filter(n => n.tagName === "meta")
      .map(n => Object.fromEntries(n.attrs.map(a => [a.name, a.value])))
    const cover = new URL("_media/human-filling-ai-with-meaning.png", base).href
    for (const key of ["og:image", "og:image:url", "twitter:image", "og:image:type"]) {
      const tags = meta.filter(tag => (tag.property ?? tag.name) === key)
      if (tags.length !== 1 || tags[0].content !== (key === "og:image:type" ? "image/png" : cover)) {
        throw new Error(`Unexpected home page ${key}`)
      }
    }
  }
  const canonical = head.childNodes.filter(n => n.tagName === "link")
    .map(n => Object.fromEntries(n.attrs.map(a => [a.name, a.value])))
    .filter(link => link.rel === "canonical")
  const path = slug === "index" || slug.endsWith("/index") ? slug.slice(0, -5) : slug
  if (canonical.length !== 1 || canonical[0].href !== base.href + path) {
    throw new Error(`Unexpected canonical URL for ${slug}`)
  }
}
console.log(`Verified ${Object.keys(index).length} canonical URLs under ${base.href}`)
const port = 8080
const server = await serve(join(root, ".quartz-public/site"), quartz, port, base.pathname)
try {
  const child = spawn(process.execPath, [join(root, "scripts/double-garden/cli.mjs"), "check",
    "--base-url", `http://127.0.0.1:${port}${base.pathname}`], { cwd: root, stdio: "inherit" })
  const code = await new Promise((resolve, reject) => {
    child.once("error", reject)
    child.once("exit", resolve)
  })
  process.exitCode = code ?? 1
} finally {
  server.close()
  server.closeAllConnections()
}

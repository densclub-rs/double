import { execFileSync } from "node:child_process"
import { createServer } from "node:http"
import { createRequire } from "node:module"
import { basename, join } from "node:path"
import { fileURLToPath } from "node:url"
import { lstatSync, mkdirSync, readFileSync, readdirSync, renameSync, rmSync, writeFileSync } from "node:fs"

const stat = file => lstatSync(file, { throwIfNoEntry: false })
const marker = "Double garden output\n"

export const colorSchemes = {
  cool: {
    lightMode: {
      light: "#ffffff", lightgray: "#e2e8ed", gray: "#718096", darkgray: "#425066",
      dark: "#172738", secondary: "#12776e", tertiary: "#188e82", highlight: "#e8f6f3",
      textHighlight: "#fff23688",
    },
    darkMode: {
      light: "#161618", lightgray: "#393639", gray: "#7f7f7f", darkgray: "#d4d4d4",
      dark: "#ebebec", secondary: "#7b97aa", tertiary: "#84a59d",
      highlight: "rgba(143, 159, 169, 0.15)", textHighlight: "#b3aa0288",
    },
  },
  warm: {
    lightMode: {
      light: "#fffaf4", lightgray: "#eee2d6", gray: "#88796f", darkgray: "#594d45",
      dark: "#2d2521", secondary: "#a85745", tertiary: "#c07a4d", highlight: "#f5e9dd",
      textHighlight: "#f1d78c88",
    },
    darkMode: {
      light: "#211c19", lightgray: "#403831", gray: "#aa9b90", darkgray: "#e1d6cd",
      dark: "#f6eee7", secondary: "#e39b7c", tertiary: "#d7a16e", highlight: "#49372d",
      textHighlight: "#d7a16e66",
    },
  },
}

export function applyColorScheme(colors, name = "warm") {
  const scheme = colorSchemes[name]
  if (!scheme) throw new Error(`Unknown color scheme "${name}"; choose warm or cool`)
  Object.assign(colors.lightMode, scheme.lightMode)
  Object.assign(colors.darkMode, scheme.darkMode)
}

export function graphCategory(filePath, kind) {
  if (typeof filePath !== "string") return
  const file = filePath === "index.md" ? "Double.md" : filePath
  if (file === "Double.md") return "double"
  if (file.startsWith("goals/")) return kind === "goal-artifact" ? "goal" : "goalSupport"
  if (file.startsWith("ideas/")) {
    if (kind === "idea-artifact") return "idea"
    if (kind === "concept-artifact") return "concept"
    if (kind === "principle-artifact") return "principle"
    return "ideaSupport"
  }
  if (file.startsWith("knowledge/")) return "knowledge"
  if (file.startsWith("people/")) return "people"
}

function replaceUnique(source, search, replacement, label) {
  const first = source.indexOf(search)
  if (first < 0 || source.indexOf(search, first + search.length) >= 0) {
    throw new Error(`Unexpected Quartz Graph script: ${label}`)
  }
  return source.slice(0, first) + replacement + source.slice(first + search.length)
}

export function patchGraphScript(source) {
  const colors = 'var r={node:"color-fill",focused:"color-fill-focused",tag:"color-fill-tag",line:"color-line",lineHighlight:"color-line-highlight",text:"color-text"}'
  const categorizedColors = 'var r={node:"color-fill",focused:"color-fill-focused",tag:"color-fill-tag",line:"color-line",lineHighlight:"color-line-highlight",text:"color-text",double:"color-fill-double",goal:"color-fill-goal",goalSupport:"color-fill-goal-support",idea:"color-fill-idea",concept:"color-fill-concept",principle:"color-fill-principle",ideaSupport:"color-fill-idea-support",knowledge:"color-fill-knowledge",people:"color-fill-people"}'
  const currentNode = 'function ct(D){var _=D.id===g;return _?it:D.id.startsWith("tags/")?at:G.has(D.id)?st:ot}'
  const categorizedNode = 'function ct(D){var C=nu.get(D.id),_=D.id===g;return _?(C?.gardenGraphCategory==="double"?rt.double:it):D.id.startsWith("tags/")?at:G.has(D.id)?st:C?.gardenGraphCategory&&rt[C.gardenGraphCategory]?rt[C.gardenGraphCategory]:ot}'
  return replaceUnique(replaceUnique(source, colors, categorizedColors, "color map"), currentNode, categorizedNode, "node color selector")
}

export function addGraphCategories(index, contentRoot, yaml) {
  for (const item of Object.values(index)) {
    const file = item.filePath
    if (typeof file !== "string") continue
    const path = join(contentRoot, file)
    const content = stat(path)?.isFile() ? readFileSync(path, "utf8") : ""
    const header = /^---\r?\n([\s\S]*?)^---[ \t]*\r?$/m.exec(content)
    const kind = header ? yaml.parse(header[1])?.kind : undefined
    const category = graphCategory(file, kind)
    if (category) item.gardenGraphCategory = category
  }
  return index
}

export function expandHomeGraph(html) {
  return setGraphDepth(html, "graph-container", -1)
}

export function setGraphDepth(html, className, depth) {
  const graph = new RegExp(`(<div class="${className}"[^>]*\\bdata-cfg=")([^"]*)(")`).exec(html)
  if (!graph) throw new Error(`Missing ${className} Graph View configuration`)
  const config = JSON.parse(graph[2].replaceAll("&quot;", '"').replaceAll("&amp;", "&"))
  config.depth = depth
  const encoded = JSON.stringify(config).replaceAll('"', "&quot;")
  return html.slice(0, graph.index) + graph[1] + encoded + graph[3] + html.slice(graph.index + graph[0].length)
}

export function build(root, quartz, url, scheme = "warm") {
  const output = join(root, ".quartz-public")
  const owner = join(output, ".owner")
  if (stat(output) && (!stat(output).isDirectory() || !stat(owner)?.isFile() || readFileSync(owner, "utf8") !== marker)) {
    throw new Error(`Unrecognized output directory: ${output}`)
  }
  const staging = join(root, ".quartz-staging")
  // Quartz's globby honors ancestor .gitignore files. Bound discovery to
  // this disposable input, otherwise Double's staging exclusion hides every page.
  execFileSync("git", ["init", "--quiet"], { cwd: staging })
  const config = join(staging, "quartz.config.yaml")
  const yaml = createRequire(join(quartz, "package.json"))("yaml")
  const settings = yaml.parse(readFileSync(join(quartz, "quartz.config.default.yaml"), "utf8"))
  for (const type of ["folder", "tag", "404"]) delete settings.layout.byPageType[type].positions.right
  const theme = settings.configuration.theme
  theme.typography.header = theme.typography.body = "Inter"
  applyColorScheme(theme.colors, scheme)
  Object.assign(settings.configuration, {
    pageTitle: "Double",
    baseUrl: url.host + url.pathname.replace(/\/$/, ""),
    analytics: null,
    ignorePatterns: [],
    links: { markdownLinkResolution: "relative" },
  })
  for (const plugin of settings.plugins) {
    if (plugin.source === "@quartz-community/footer") {
      plugin.options.links = {
        GitHub: "https://github.com/densclub-rs/double",
        Telegram: "https://t.me/densklubchat",
      }
    }
    if (plugin.source === "@quartz-community/graph") {
      plugin.options = { localGraph: { depth: 1, fontSize: 0.75, linkDistance: 42, scale: 0.9 } }
    }
    if (plugin.source === "@quartz-community/created-modified-date") plugin.options.priority = ["frontmatter", "filesystem"]
    if (["@quartz-community/graph", "@quartz-community/search"].includes(plugin.source)) plugin.enabled = true
    if (["@quartz-community/og-image", "@quartz-community/cname", "@quartz-community/content-meta",
      "@quartz-community/reader-mode"].includes(plugin.source)) plugin.enabled = false
  }
  writeFileSync(config, yaml.stringify(settings))
  const site = join(staging, "site")
  execFileSync(process.execPath, ["quartz/bootstrap-cli.mjs", "build", "-C", config,
    "-d", join(staging, "content"), "-o", site], { cwd: quartz, stdio: "inherit" })
  for (const file of ["index.html", "static/contentIndex.json"]) {
    if (!stat(join(site, file))?.isFile()) throw new Error(`Missing Quartz output: ${file}`)
  }
  const indexPath = join(site, "static/contentIndex.json")
  const index = addGraphCategories(JSON.parse(readFileSync(indexPath, "utf8")), join(staging, "content"), yaml)
  writeFileSync(indexPath, JSON.stringify(index))
  let graphScripts = 0
  for (const file of readdirSync(site, { recursive: true })) {
    if (!file.endsWith(".js")) continue
    const path = join(site, file)
    const script = readFileSync(path, "utf8")
    if (!script.includes('var r={node:"color-fill",focused:"color-fill-focused"')) continue
    writeFileSync(path, patchGraphScript(script))
    graphScripts++
  }
  if (graphScripts !== 1) throw new Error(`Expected one Quartz Graph script; found ${graphScripts}`)
  const css = readFileSync(fileURLToPath(new URL("./garden.css", import.meta.url)), "utf8")
  const prefix = settings.configuration.baseUrl + "/"
  for (const file of readdirSync(site, { recursive: true })) {
    if (!/\.(html|xml)$/.test(file)) continue
    const path = join(site, file)
    let html = readFileSync(path, "utf8")
    if (url.protocol === "http:") html = html.replaceAll(`https://${prefix}`, `http://${prefix}`)
    if (file.endsWith(".html")) {
      // Quartz may emit auxiliary HTML documents without a Graph component.
      // Indexed content pages are checked for Graph View by the garden checker.
      if (file !== "404.html" && html.includes('class="global-graph-container"')) {
        html = setGraphDepth(html, "global-graph-container", file === "index.html" ? -1 : 1)
      }
      if (file === "index.html") html = expandHomeGraph(html)
      html = html.replace("</head>", `<style>${css}</style></head>`)
      if (file === "index.html") {
        // Quartz uses the same default image URL for Open Graph and Twitter.
        const cover = "_media/human-filling-ai-with-meaning.png"
        if (!stat(join(site, cover))?.isFile()) throw new Error(`Missing home cover: ${cover}`)
        html = html.replaceAll(new URL("static/og-image.png", url).href, new URL(cover, url).href)
          .replace('property="og:image:type" content="image/.png"', 'property="og:image:type" content="image/png"')
        const sections = ["README", "Ideas", "Goals", "Knowledge", "People"]
          .map(label => `<a href="./${label.toLowerCase()}${label === "README" ? "" : "/"}">${label}</a>`).join("")
        html = html.replace('<div class="page-header">', `<nav class="garden-nav" aria-label="Sections">${sections}</nav><div class="page-header">`)
      }
    }
    writeFileSync(path, html)
  }
  if (!stat(output)) {
    mkdirSync(output)
    writeFileSync(owner, marker)
  }
  const target = join(output, "site")
  rmSync(target, { recursive: true, force: true })
  renameSync(site, target)
  writeFileSync(join(output, "toolchain"), basename(quartz))
  console.log(`Built ${target} for ${url.href}`)
  return target
}

export async function serve(output, quartz, port, prefix = "/") {
  const handler = createRequire(join(quartz, "package.json"))("serve-handler")
  const server = createServer((req, res) => {
    if (!req.url.startsWith(prefix)) {
      res.writeHead(404).end()
      return
    }
    req.url = req.url.slice(prefix.length - 1)
    res.setHeader("Cache-Control", "no-store")
    handler(req, res, { public: output, directoryListing: false, cleanUrls: true })
      .catch(error => {
        console.error(error.message)
        res.destroy()
      })
  })
  await new Promise((resolve, reject) => {
    server.once("error", reject)
    server.listen(port, "127.0.0.1", resolve)
  })
  console.log(`Preview: http://127.0.0.1:${port}/ (Ctrl+C to stop)`)
  return server
}

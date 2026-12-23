import { execFileSync } from "node:child_process"
import { existsSync, lstatSync, mkdirSync, mkdtempSync, readFileSync, renameSync, rmSync, writeFileSync } from "node:fs"
import { resolve } from "node:path"
import { fileURLToPath } from "node:url"

const root = fileURLToPath(new URL("../../", import.meta.url))
const repo = "https://github.com/jackyzha0/quartz.git"
const run = (cwd, command, ...args) =>
  execFileSync(command, args, { cwd, encoding: "utf8", stdio: ["ignore", "pipe", "inherit"] }).trim()

async function latest() {
  const headers = { Accept: "application/vnd.github+json" }
  if (process.env.GH_TOKEN) headers.Authorization = `Bearer ${process.env.GH_TOKEN}`
  const response = await fetch("https://api.github.com/repos/jackyzha0/quartz/releases/latest", {
    headers,
    signal: AbortSignal.timeout(30000),
  })
  if (!response.ok) throw new Error(`Quartz release lookup failed: HTTP ${response.status}`)
  const { tag_name: tag, draft, prerelease } = await response.json()
  if (draft || prerelease || !/^v?\d+\.\d+\.\d+$/.test(tag)) throw new Error("Invalid stable Quartz release")
  const ref = `refs/tags/${tag}`
  const refs = run(root, "git", "ls-remote", "--exit-code", repo, ref, `${ref}^{}`)
  const commit = refs.split("\n").at(-1).split("\t")[0]
  if (!/^[a-f0-9]{40}$/.test(commit)) throw new Error(`Cannot resolve ${tag}`)
  return { tag, commit }
}

function verify(dir, commit) {
  const git = (...args) => run(dir, "git", ...args)
  if (git("rev-parse", "HEAD") !== commit || git("status", "--porcelain", "--untracked-files=no")) {
    throw new Error(`Unexpected Quartz checkout or local edits in ${dir}`)
  }
  if (!existsSync(resolve(dir, "node_modules/.package-lock.json"))) {
    throw new Error(`Incomplete Quartz dependencies in ${dir}`)
  }
}

export async function setup({ lookup = latest, base = root, repository = repo } = {}) {
  const { tag, commit } = await lookup()
  const npm = run(base, "npm", "--version")
  console.log(`Quartz ${tag} (${commit}); Node ${process.version}; npm ${npm}`)
  for (const name of [".dist", ".dist/garden"]) {
    const path = resolve(base, name)
    if (!existsSync(path)) mkdirSync(path)
    if (!lstatSync(path).isDirectory()) throw new Error(`Expected a directory: ${path}`)
  }
  const cache = resolve(base, ".dist/garden")
  const target = resolve(cache, `${commit}-${process.version}-${npm}-${process.platform}-${process.arch}`)
  if (existsSync(target)) {
    if (!lstatSync(target).isDirectory() || readFileSync(resolve(target, ".git/garden-ready"), "utf8") !== commit) {
      throw new Error(`Unrecognized cache: ${target}`)
    }
    verify(target, commit)
    console.log("Reusing verified Quartz installation")
    return target
  }
  const staging = mkdtempSync(resolve(cache, "install-"))
  try {
    run(staging, "git", "clone", "--quiet", "--depth=1", "--branch", tag, repository, ".")
    if (run(staging, "git", "rev-parse", "HEAD") !== commit) throw new Error("Quartz tag changed during setup")
    execFileSync("npm", ["ci", "--engine-strict", "--no-audit", "--no-fund"], { cwd: staging, stdio: "inherit" })
    verify(staging, commit)
    writeFileSync(resolve(staging, ".git/garden-ready"), commit)
    renameSync(staging, target)
    console.log(`Installed Quartz in ${target}`)
    return target
  } catch (error) {
    rmSync(staging, { recursive: true, force: true })
    throw error
  }
}

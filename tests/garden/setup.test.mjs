import test from "node:test"
import assert from "node:assert/strict"
import { execFileSync } from "node:child_process"
import { mkdirSync, mkdtempSync, rmSync, writeFileSync } from "node:fs"
import { tmpdir } from "node:os"
import { join } from "node:path"
import { setup } from "../../scripts/double-garden/setup.mjs"

test("refresh selects a new release and fails closed on missing lookup or modified checkout", async t => {
  const base = mkdtempSync(join(tmpdir(), "garden-test-"))
  t.after(() => rmSync(base, { recursive: true, force: true }))
  const repository = join(base, "upstream")
  mkdirSync(repository)
  const git = (...args) => execFileSync("git", args, { cwd: repository, encoding: "utf8" }).trim()
  git("init", "-q")
  const manifest = { name: "fixture", version: "1.0.0", dependencies: { sample: "file:sample" } }
  const sample = { name: "sample", version: "1.0.0" }
  mkdirSync(join(repository, "sample"))
  writeFileSync(join(repository, "sample/package.json"), JSON.stringify(sample))
  writeFileSync(join(repository, "package.json"), JSON.stringify(manifest))
  writeFileSync(join(repository, "package-lock.json"), JSON.stringify({
    lockfileVersion: 3, packages: { "": manifest, sample, "node_modules/sample": { resolved: "sample", link: true } },
  }))
  function release(tag) {
    writeFileSync(join(repository, "version"), tag)
    git("add", ".")
    git("-c", "user.name=fixture", "-c", "user.email=test@example.org", "-c", "commit.gpgsign=false", "commit", "-qm", tag)
    git("tag", tag)
    return { tag, commit: git("rev-parse", "HEAD") }
  }
  let current = release("v1.0.0")
  const refresh = () => setup({ base, repository, lookup: () => current })
  const first = await refresh()
  assert.equal(await refresh(), first)
  current = release("v1.1.0")
  const second = await refresh()
  assert.notEqual(second, first)
  writeFileSync(join(second, "version"), "edited")
  await assert.rejects(refresh, /local edits/)
  await assert.rejects(setup({ base, repository, lookup: () => { throw new Error("offline") } }), /offline/)
})

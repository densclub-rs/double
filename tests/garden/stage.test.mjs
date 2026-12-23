import test from "node:test"
import assert from "node:assert/strict"
import { execFileSync } from "node:child_process"
import { existsSync, mkdirSync, mkdtempSync, readFileSync, rmSync, symlinkSync, writeFileSync } from "node:fs"
import { tmpdir } from "node:os"
import { dirname, join } from "node:path"
import { setup } from "../../scripts/double-garden/setup.mjs"
import { stage } from "../../scripts/double-garden/stage.mjs"

test("stage uses working-tree status, preserves links and drops stale pages", async t => {
  const quartz = await setup()
  const root = mkdtempSync(join(tmpdir(), "garden-stage-"))
  t.after(() => rmSync(root, { recursive: true, force: true }))
  const git = (...args) => execFileSync("git", args, { cwd: root })
  git("init", "-q")
  const write = (file, value) => {
    mkdirSync(dirname(join(root, file)), { recursive: true })
    writeFileSync(join(root, file), value)
  }
  const content = join(root, ".quartz-staging/content")
  const read = file => readFileSync(join(content, file), "utf8")
  const stable = "---\nstatus: stable\n---\n"
  const draft = "---\nstatus: draft\n---\n"
  write("Double.md", stable + "# Double\n\n[Install](README.md)")
  write(".gitignore", ".quartz-staging/\ngoals/private/\n")
  write("goals/private/secret.md", stable)
  write("goals/team/team.md", draft)
  write("goals/team/child.md", draft)
  git("add", ".")
  write("goals/team/child.md", stable + "# New text\n")
  write("_media/photo.png", "image")
  write("_media/unused.png", "other")
  write("README.md", stable + `[Team](goals/team/)
[Child](goals/team/child.md#New%20text)
[Draft](goals/team/team.md#Notes)
[External](https://example.org/#Notes)
![Photo](_media/photo.png)`)
  const map = await stage(root, quartz)
  assert.deepEqual(map.documents.sort(), ["Double.md", "README.md", "goals/team/child.md"])
  assert.equal(map.routes.index, "Double.md")
  assert.match(read("index.md"), /# Double/)
  assert.ok(!read("index.md").includes("goals/team/child.md"))
  assert.deepEqual(map.assets, ["_media/photo.png"])
  assert.equal(read("_media/photo.png"), "image")
  assert.match(read("README.md"), /\[Team\]\(goals\/team\/index.md\)/)
  assert.match(read("README.md"), /child.md#new-text/)
  assert.ok(read("README.md").includes("[Draft](https://github.com/densclub-rs/double/blob/main/goals/team/team.md#Notes)"))
  assert.ok(read("README.md").includes("[External](https://example.org/#Notes)"))
  assert.ok(!read("goals/team/index.md").includes("child.md"))
  write("goals/team/child.md", stable + "# New text\n# New text\n")
  await assert.rejects(stage(root, quartz), /Ambiguous heading/)
  assert.equal(read("goals/team/child.md"), stable + "# New text\n")
  write("goals/team/child.md", draft)
  await stage(root, quartz)
  assert.ok(!existsSync(join(content, "goals/team/child.md")))
  assert.ok(!existsSync(join(content, "goals/team/index.md")))
  symlinkSync(join(root, "goals/private/secret.md"), join(root, "goals/link.md"))
  write("README.md", stable + "[Link](goals/link.md)")
  await assert.rejects(stage(root, quartz), /Missing destination/)
  write("README.md", stable + "[Bad](../outside.md)")
  await assert.rejects(stage(root, quartz), /Outside repository/)
  write("README.md", "---\nstatus: [\n---\n")
  await assert.rejects(stage(root, quartz), /README.md/)
  write("README.md", stable)
  write("ideas/ideas.md", stable)
  write("ideas/index.md", stable)
  await assert.rejects(stage(root, quartz), /Route collision/)
})

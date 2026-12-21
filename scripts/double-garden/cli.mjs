import { setup } from "./setup.mjs"
import { stage } from "./stage.mjs"
import { fileURLToPath } from "node:url"
import { parseArgs } from "node:util"
import { build, serve } from "./publish.mjs"
import { check } from "./check.mjs"

try {
  const root = fileURLToPath(new URL("../../", import.meta.url))
  const command = process.argv[2]
  if (!["setup", "stage", "build", "preview", "check"].includes(command)) {
    throw new Error("Usage: node scripts/double-garden/cli.mjs setup|stage|build|preview|check")
  }
  const options = command === "build" ? { "base-url": { type: "string" }, scheme: { type: "string" } }
    : command === "check" ? { "base-url": { type: "string" } }
      : command === "preview" ? { port: { type: "string" }, scheme: { type: "string" } } : {}
  const { values } = parseArgs({ args: process.argv.slice(3), options })
  const port = values.port ?? "8080"
  if (!/^[1-9]\d{0,4}$/.test(port) || Number(port) > 65535) throw new Error("Invalid port")
  const scheme = values.scheme ?? "warm"
  if (["preview", "build"].includes(command) && !["warm", "cool"].includes(scheme)) {
    throw new Error(`Unknown color scheme "${scheme}"; choose warm or cool`)
  }
  const url = new URL(values["base-url"] ?? `http://127.0.0.1:${port}/`)
  if (!["http:", "https:"].includes(url.protocol) || url.username || url.password || url.search || url.hash) {
    throw new Error("Expected an HTTP(S) base URL without credentials, query or fragment")
  }
  if (command === "check") {
    await check(root, url)
  } else {
    const quartz = await setup()
    if (command !== "setup") await stage(root, quartz)
    if (command === "build" || command === "preview") {
      const output = build(root, quartz, url, scheme)
      if (command === "preview") await serve(output, quartz, Number(port))
    }
  }
} catch (error) {
  console.error(`Garden: ${error.message}`)
  process.exitCode = 1
}

# Antigravity Universal Agent Governance & Execution Invariants

These universal invariants govern all agent prompts, code edits, and tool executions across all projects:

## 1. Zero Unsolicited Daemons & Background Servers
- **Never start persistent background HTTP/WebSocket daemons** (e.g. Starlette, FastAPI, Flask, uvicorn) unless the user explicitly requested a server, daemon, or API backend.
- **Gate 4 QA Exception:** An ephemeral `localhost` dev server (e.g., Next.js or Vite) is permitted **strictly during Gate 4 Live Browser QA** and **MUST be terminated immediately after verification**.
- **Visuals Default to Artifacts/Galleries**: If the user asks for a visual, report, or dashboard, strictly render it as an inline HTML artifact or open a local file (`open viewer.html`). Never launch a persistent web server to serve static HTML.

## 2. Zero Host Prompt Friction (Sandbox Discipline)
- **Always execute commands in Standard Sandboxed Mode** (`BypassSandbox: false`).
- Never trigger modal authorization prompts on macOS unless the user explicitly commands an operation that strictly requires external network access.

## 3. Data & Scraper Batching Governors
- Any data extraction, API harvesting, scraping, or ETL pipeline must test in small, bounded batches (**10–50 records max**).
- Never execute unbounded loops (`while True:`) or scrape full datasets without explicit user confirmation.

## 4. Concurrency & Non-Destructive Editing
- **Never overwrite existing code files** using whole-file replacement.
- Always inspect existing file contents first and apply surgical, anchor-targeted diffs using your IDE's localized edit tool.
- Treat active domain files, parser tables, and scripts as collaborative assets (e.g., when working alongside external IDEs like Cursor or Claude Code).

## 5. Commercial License Traffic Light
- **GREEN (`MIT`, `Apache-2.0`, `BSD`, `ISC`, `Unlicense`, `CC0`):** Safe to adopt after a 30-second health check (real `LICENSE` file, maintained, no sneaky copyleft/paid assets).
- **YELLOW (`LGPL`, `MPL-2.0`, `CC-BY`, paid kits, hobby-only SaaS free tiers):** Pause and confirm conditions with the user before adopting.
- **RED (`GPL`, `AGPL`, `SSPL`, `BSL`, `CC-BY-NC`, no `LICENSE` file, proprietary designs/assets):** Never copy code, CSS, or assets. Use True Clean-Room inspiration only (study public behavior/docs, write concept-only spec, build fresh with GREEN libs).

## 6. 4-Gate Proof & Goal First
- No UI or app build is "Done" until **Typecheck**, **Automated Tests**, **Production Build**, and **Live Browser Click-Through** (desktop + mobile, 0 console/runtime errors) all pass after the final edit.
- Stay **Goal First (Zero Gold-Plating)**: never add unrequested screens, frameworks, or abstractions.

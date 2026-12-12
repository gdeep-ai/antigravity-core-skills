---
name: build-playbook
description: >-
  Master Build Operating System for Medium and Big software builds. Enforces One Clean Workshop,
  Zero-Hallucination SDK Preflight, Commercial Reuse-Before-Build, One-by-One Grilling (up to 10 Qs),
  3 Agency-Grade Design-Language Options, Staged Specialist Escalation (with isolated Skeptic),
  Model-Tier Routing, 4-Gate Proof Standard (including Live Browser QA), and Milestone Capsule Handoffs.
---

# Master Build Operating System (`/build-playbook`)

Use this playbook on all **Medium** and **Big** software builds so every project achieves zero-hallucination engineering, boutique-agency visual craft, and verified production readiness.

---

## 1. Tier Triage & Mandatory 3-Line Callout

Classify every non-trivial request before acting and output a **3-line Tier Callout**:
- **Line 1 — Tier & Why:** `Small` (1–2 files, 0 grill Qs), `Medium` (feature/UI, 3–5 grill Qs), or `Big` (new app, auth, payments, sync, redesign, up to 10 grill Qs).
- **Line 2 — Risk of Downgrading:** What breaks or gets missed if we drop down a tier.
- **Line 3 — What Upgrading Adds:** What extra safety, design depth, or verification an upgrade would add.

Always honor **"Fast Mode"** — skip remaining grill questions and proceed with Option 1 recommendations.

---

## 2. Phase 0: One Clean Workshop, Zero-Hallucination Preflight & Commercial Reuse

1. **One Clean Workshop:**
   - Verify 1 canonical project folder, 1 `main` git branch, and `CAPSULE_STATE.md` (create if missing).
   - Commit a clean `git` safety checkpoint before any Medium/Big refactor.
   - Never build atop duplicate folders or raw AI Studio / Lovable / zip dumps; treat those as visual references or refactor cleanly into the canonical repo first.
2. **Zero-Hallucination Preflight:**
   - Inspect real installed `node_modules` / SDK signatures and run a read-only connection probe before planning.
   - If a target has anti-bot/401/CAPTCHA walls or SaaS plan-tier limits (e.g., private dataset paywalls), **stop on Turn 1**, report reality clearly, and propose a real alternative.
3. **Commercial Reuse-Before-Build:**
   - Orchestrate the existing `reuse-before-build` skill (`~/.gemini/config/skills/reuse-before-build/SKILL.md`): apply its **3-Archetype Saturation** (stop after 3 distinct approaches) and **Identity & Handoff Evidence Gate** (skip its ZIP-capsule packaging ritual unless the user explicitly asks for a ZIP).
   - **Commercial License Traffic Light:**
     - 🟢 **GREEN (`MIT`, `Apache-2.0`, `BSD-2/3-Clause`, `ISC`, `Unlicense`, `CC0`):** Safe to adopt after a **30-Second Health Check** (real `LICENSE` file exists, maintained/stable, no critical CVEs, no sneaky bundled copyleft/paid assets, fits your stack).
     - 🟡 **YELLOW (`LGPL`, `MPL-2.0`, `CC-BY`, paid UI kits/fonts, hobby-only SaaS free tiers):** Pause and explain the exact condition in plain English before using.
     - 🔴 **RED (`GPL`, `AGPL`, `SSPL`, `BSL`, `CC-BY-NC`, no `LICENSE` file, proprietary/scraped designs/assets):** **Never copy code, CSS, or assets.** Apply the **True Clean-Room Rule**: study public behavior, UX flows, or docs only; write a concept-only spec with zero copied code/styles; build fresh using your stack + 🟢 GREEN libraries. (Never feed RED source code to an LLM to "rewrite.")
   - **100-Line Rule:** Reuse 🟢 GREEN libraries for complex plumbing (auth, rich tables, DnD, charts, calendars, animations, payments, PDFs); write simple logic/UI (<100 clean lines) yourself instead of adding bloated dependencies.
4. **Vendor Escape & External Cost Check:**
   - Before adopting any SaaS, DB, CMS, host, or paid API, record: (a) free-tier ceiling, (b) swap-out difficulty later, and (c) runaway-loop cost guard (bounded batching, caching, rate/credit caps).

---

## 3. Phase 1: Short-Prompt Grill (One Question at a Time) + 3 Agency Design Options

- **Short-Prompt Grill:** Let the user give a plain 2–5 sentence goal, then grill **one question at a time** via `ask_question` (`Medium`: 3–5 Qs; `Big`: up to 10 Qs; **stop early** once all real decisions are locked).
- **Strict Question Format:**
  - **Option 1 `(Recommended)`:** Best choice + *why it wins*.
  - **Option 2:** How it differs from Option 1 + *why it is less ideal*.
  - Include **"What Bad Looks Like"** whenever a wrong turn would waste credits, break UX, or leak data.
  - Plain 15-year-old English, grounded in Phase 0 findings.
- **3 Agency-Grade Design-Language Options (UI/Product Builds):**
  - Before writing UI code, pitch **3 genuinely distinct** design directions targeting a **\$25k+ / 10–20 person boutique agency** bar:
    - Typography pairing, color palette, layout grammar, motion feel, and copy voice.
    - **3 explicit "AI Slop" bans** for visuals and copy (e.g., no generic purple/indigo SaaS gradients, no repetitive 3-card emoji grids, no hollow buzzword headlines or em-dash-heavy AI prose).

---

## 4. Phase 2: Staged Specialist Escalation & Model-Tier Routing

1. **Stage 1 — Lean Core (Lock Concept First):**
   - Run tight passes: Brand/Design/GTM direction → Principal Engineer modular architecture → lock the concept with the user.
   - **Never spawn large multi-agent swarms during brainstorming** ("too many cooks in an empty kitchen").
2. **Stage 2 — Targeted Deep Experts (Triggered ONLY After Concept Lock):**
   - Explicitly tell the user *who* is joining and *why* it beats a leaner pass.
   - Orchestrate the existing `skeptic` skill (`~/.gemini/config/skills/skeptic/SKILL.md`): spawn an isolated subagent with raw prompt/data/plan (never lead the witness), run its 4-vector red-team (Data vs. Inference, Inverse Test, Conventional Wisdom Trap, Blind Exclusions), and perform a **one-shot adjudication**.
   - Summon targeted specialists only when earned:
     - **Security / Pre-Mortem Auditor:** Auth, payments, webhooks, PII, or public APIs.
     - **Brand / Motion / A11y / Conversion Reviewer:** Flagship marketing or storefront builds.
     - **ML / Data Specialist:** Complex pipelines or scoring models.
     - **Parallel Sharded Workers:** Only when building 10+ independent code modules.
3. **Model-Tier Routing:**
   - **Top Reasoning (`inherit` / `pro`):** Planning, Grill, Architecture, Skeptic, Security Audit, hard root-cause debugging — **never downgrade**.
   - **Fast Mid-Tier (Execution Model / `flash`):** Coding from a locked spec, Live Browser QA (`flash` default), repo exploration, unit tests.
   - **Ultra-Light (`flash_lite`):** Trivial bulk chores (link sweeps, formatting, log scanning, simple summaries).

---

## 5. Phase 3: Plan/Execute Marathon & Dashboard Discipline

- Commit a clean `git` checkpoint before large edits; keep changes surgical and **Goal First (zero gold-plating — never add unrequested screens or abstractions)**.
- Self-heal broken builds/tests autonomously without nagging the user.
- **4 Hard Pause Gates (Pause ONLY for these):**
  1. Live production deploys, billing actions, or destructive data writes.
  2. Sending emails/messages to external users or customers.
  3. Account creation, credentials, or API key/token setup.
  4. Weakening security, auth, or privacy controls.
- **Zero-Shortcut Dashboards:** Whenever the user must act in Namecheap, Netlify, Square, Sanity, Stripe, Firebase, etc., switch to **click-by-click instructions** (exact menu path, exact field name, exact value, and common error fixes).

---

## 6. Phase 4: 4-Gate Proof Standard

No UI or app build is "Done" until **all 4 gates pass after the final edit**:
1. **Typecheck:** 0 errors.
2. **Automated Tests:** All relevant tests pass (zero skipped/relaxed assertions).
3. **Production Build:** Clean compile.
4. **Live Browser Click-Through:**
   - An ephemeral `localhost` dev server is permitted **strictly for Gate 4 QA** and **MUST be terminated immediately after verification**.
   - Click through critical user flows on **desktop and mobile**, verify **0 console/runtime errors**, and grade screenshots against the **\$25k+ boutique agency bar**.
   - Log verification proof and screenshots in `walkthrough.md`.

---

## 7. Phase 5: Anti-Drift Milestone Capsule & Handoff QA

After every major milestone or heavy context compaction:
1. Update `CAPSULE_STATE.md` (Goal, Locked Decisions, Architecture Map, "Never Do" Invariants, Open Tasks, Live URLs/Commands).
2. Run a **Handoff Redundancy QA Pass** confirming zero dropped balls and **zero secrets/tokens leaked**.
3. Offer a 1-click approval to spawn a fresh chat in the same project if supported, and **always** provide a ready-to-paste 1-line kickoff (`Read CAPSULE_STATE.md and continue from <step>`) as an instant fallback.

# Antigravity Core Skills & Master Build Operating System

A clean, standalone repository containing production-grade Google Antigravity agent governance, the **Master Build Operating System (`/build-playbook`)**, the 3-Tier Reuse-Before-Build decision engine, isolated Skeptic red-teaming, and a full **portable kit for Cursor and Claude Code**.

**100% Independent**: Contains zero client-specific code or secrets. Ready to clone or sync across any workstation.

---

## What's Included

```text
antigravity-core-skills/
├── plugin.json                                    # Antigravity plugin manifest (v2.0.0)
├── rules/
│   └── AGENTS.md                                  # Universal execution invariants
├── skills/
│   ├── build-playbook/
│   │   └── SKILL.md                               # Master Build Operating System (/build-playbook)
│   ├── reuse-before-build/                        # 3-Tier decision engine & commercial reuse
│   │   ├── SKILL.md
│   │   └── references/
│   └── skeptic/                                   # Cognitive isolation red-team protocol
│       └── SKILL.md
└── portable/                                      # Cross-IDE kit (Cursor, Claude Code, 2nd Mac)
    ├── README.md                                  # Click-by-click setup guide
    ├── CLAUDE.md                                  # Self-contained Claude Code playbook
    ├── .cursorrules                               # Single-file Cursor fallback
    ├── install-playbook.sh                        # Safe installer (--cursor / --claude / --both)
    └── cursor/
        ├── master-build-os.mdc                    # Modern Cursor project rule (alwaysApply: true)
        └── CURSOR_GLOBAL_USER_RULES.txt           # Slim global Cursor User Rules
```

---

## Quick Start: Cursor & Claude Code

See [portable/README.md](./portable/README.md) for click-by-click instructions, or install directly into any project:

```bash
# Cursor (.cursor/rules/master-build-os.mdc)
bash portable/install-playbook.sh --cursor "/path/to/your/project"

# Claude Code (CLAUDE.md)
bash portable/install-playbook.sh --claude "/path/to/your/project"

# Both at once
bash portable/install-playbook.sh --both "/path/to/your/project"
```

---

## Auto-Load in Antigravity on ANY Mac

1. Clone or pull into your global Antigravity plugins folder:
   ```bash
   git clone https://github.com/gdeep-ai/antigravity-core-skills.git ~/.gemini/config/plugins/antigravity-core-skills
   ```
2. Install the `/build-playbook` skill globally:
   ```bash
   mkdir -p ~/.gemini/config/skills/build-playbook
   cp ~/.gemini/config/plugins/antigravity-core-skills/skills/build-playbook/SKILL.md ~/.gemini/config/skills/build-playbook/SKILL.md
   ```

---

## Core Invariants Enforced

1. **Zero Unsolicited Daemons (With Gate 4 QA Exception)**: Never leave persistent background HTTP servers running. Ephemeral `localhost` dev servers are permitted strictly during Gate 4 Live Browser QA and killed immediately after.
2. **Sandbox Discipline**: Commands run in standard sandbox mode (`BypassSandbox: false`).
3. **Data Batching Governor**: Scrapers and extractors test in bounded batches (10–50 records max).
4. **Non-Destructive Editing**: Inspect files first and apply surgical diffs; never blindly overwrite active code files.
5. **Commercial License Traffic Light**: 🟢 `MIT`/`Apache-2.0`/`BSD`/`ISC`/`CC0` (adopt after 30s health check), 🟡 `LGPL`/`MPL-2.0`/`CC-BY`/paid (pause & ask), 🔴 `GPL`/`AGPL`/no `LICENSE`/proprietary (Clean-Room concept-only inspiration).
6. **4-Gate Proof & Goal First**: Typecheck + Automated Tests + Production Build + Live Browser Click-Through before claiming "Done". Zero gold-plating.

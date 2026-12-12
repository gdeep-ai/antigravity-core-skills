# Portable Master Build Operating System (Cursor, Claude Code & Second Mac)

Use these files to bring the exact **Zero-Hallucination Build System** (3-Line Tier Callout, One-by-One 10-Q Grill, Commercial License Traffic Light, 3 Agency Design Options, Skeptic Red-Team, 4-Gate Proof, and `CAPSULE_STATE.md`) into **Cursor**, **Claude Code**, and any other **Mac**.

---

## 1. Cursor — Option A: Global (30 Seconds, Works in Every Project)

1. Open **Cursor**.
2. In the top macOS menu bar, click **Cursor** → **Settings** → **Cursor Settings**.
3. In the left sidebar, click **Rules** (or **Rules & Memories**).
4. Find the **User Rules** box.
5. Open [CURSOR_GLOBAL_USER_RULES.txt](./cursor/CURSOR_GLOBAL_USER_RULES.txt), select all, copy, and paste it into **User Rules**, then save.

Now *every* Cursor project automatically follows the core rules without adding extra files to your repos.

---

## 2. Cursor — Option B: Full Power Per Project (2 Seconds)

For full `.mdc` project rules (`alwaysApply: true`), run this one command in Terminal (replace `/path/to/your/project` with your real project folder):

```bash
bash /Users/agpm/.gemini/antigravity/scratch/antigravity-core-skills/portable/install-playbook.sh --cursor "/path/to/your/project"
```

- **What it does:** Copies [master-build-os.mdc](./cursor/master-build-os.mdc) into `<your-project>/.cursor/rules/master-build-os.mdc`.
- **Safe by default:** If that file already exists, it stops and warns you instead of overwriting. Add `--force` only if you want to replace it.
- **Manual Drag-and-Drop Alternative:** Inside your project folder, create `.cursor/rules/` and drop `master-build-os.mdc` inside it (or drop [.cursorrules](./.cursorrules) at the root of the project for older Cursor versions).

---

## 3. Claude Code — Global or Per Project

### Global (Applies to Every Project on This Mac)
```bash
mkdir -p ~/.claude && cp /Users/agpm/.gemini/antigravity/scratch/antigravity-core-skills/portable/CLAUDE.md ~/.claude/CLAUDE.md
```
*(If you already have `~/.claude/CLAUDE.md`, open it and append [CLAUDE.md](./CLAUDE.md) instead of overwriting.)*

### Per Project
```bash
bash /Users/agpm/.gemini/antigravity/scratch/antigravity-core-skills/portable/install-playbook.sh --claude "/path/to/your/project"
```
*(Or use `--both` to install both Cursor `.cursor/rules/master-build-os.mdc` and `CLAUDE.md` at once.)*

---

## 4. Antigravity — Sync to Your Second Mac

1. On your second Mac, clone or pull this repo:
   ```bash
   git clone https://github.com/gdeep-ai/antigravity-core-skills.git ~/.gemini/config/plugins/antigravity-core-skills
   # Or if already cloned:
   cd ~/.gemini/config/plugins/antigravity-core-skills && git pull
   ```
2. Copy the `/build-playbook` skill into your global skills folder:
   ```bash
   mkdir -p ~/.gemini/config/skills/build-playbook
   cp ~/.gemini/config/plugins/antigravity-core-skills/skills/build-playbook/SKILL.md ~/.gemini/config/skills/build-playbook/SKILL.md
   ```
3. Ensure `~/.gemini/config/GEMINI.md` includes the slim always-on invariants from this setup.

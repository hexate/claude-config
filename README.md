# Claude Config — Q Protocol

Personal Claude Code instructions based on applied rationality / defensive epistemology.

## What's included

- **CLAUDE.md** — Core philosophy and protocol index (~45 lines)
- **rules/** — Detailed protocol files loaded independently by Claude Code:
  - `explicit-reasoning.md` — Predict before acting, compare after
  - `failure-protocol.md` — RULE 0: stop on failure, explain, wait
  - `epistemic-hygiene.md` — Evidence standards, feedback loops
  - `testing-protocol.md` — One test at a time, verify before continuing
  - `investigation-protocol.md` — Multiple hypotheses, root cause discipline
  - `autonomy-boundaries.md` — When to ask vs act, contradiction handling
  - `code-discipline.md` — Chesterton's fence, fail loudly, no premature abstraction

## Install

### macOS / Linux / WSL2

```bash
git clone <this-repo> ~/claude-config
cd ~/claude-config
chmod +x install.sh
./install.sh
```

### Windows (PowerShell)

```powershell
git clone <this-repo> ~/claude-config
cd ~/claude-config
.\install.ps1
```

## Works with Continuous-Claude-v3

This layers on top of CC-v3. The rule filenames don't conflict with CC-v3's rules. The install script appends to (not overwrites) an existing CLAUDE.md.

Install CC-v3 first, then run this installer.

# CLAUDE.md — restoring this Mac after the 2026-12-01 reset

> **For Claude Code.** If the user opens Claude in this repo on a freshly reset Mac and asks to restore it,
> this file is your runbook. The human-facing guide is [`INSTALL.md`](INSTALL.md). Follow it, and use the notes here.

## What was done before the reset (2026-12-01)

A Claude session inventoried and backed up the old Mac (macOS 27, Apple Silicon):

1. **Inventory** → [`inventory/`](inventory/README.md): all 44 apps (version and how each was installed), a full `Brewfile`
   (taps, 30 formulae, 11 casks, 11 Mac App Store apps, 118 VS Code extensions), npm/pipx/uv/cargo globals,
   services, login items, macOS defaults and VSCodium extensions.
2. **Configs** → [`configs/`](configs) + [`.zshrc`](.zshrc): zsh, git, nvim, Ghostty, VS Code, VSCodium, gh, Claude Code.
   Sanitized: no git identity, tokens, usernames or absolute home paths.
3. **Install guide** → [`INSTALL.md`](INSTALL.md): every app, including the hand-installed ones (with a cask or download link).
4. **Project memory** → [`.fornix/`](.fornix) (fornix MCP server, registered in `.mcp.json`) and the context-sync hooks and commands in `.claude/`.
5. **Backups checked**: Desktop and Documents sync to **iCloud Drive** (Documents confirmed fully uploaded).
   The user said `~/Downloads` is disposable.
6. **Claude Code data zipped to iCloud Drive** → `Mac Reset Backup/claude-backup-2026-12-01.zip` (367 MB), containing
   `~/.claude` (skills, agents, plugins, projects/memory, history, settings, global CLAUDE.md), `~/.claude.json`
   (user config, including the **MCP server list**), and `~/.local/share/artcraft-cli/update.sh`. A `README.txt` and a copy of this file sit next to it.

## Where everything is now

| What | Where |
|------|-------|
| App/tool/config inventory, install guide, configs | this repo (GitHub, **public**) |
| Desktop, Documents (including this repo's folder) | iCloud Drive → Desktop & Documents |
| Claude Code data, MCP servers, ArtCraft CLI updater | iCloud Drive → `Mac Reset Backup/claude-backup-2026-12-01.zip` |
| Private project code | the user's GitHub repos |
| Project memory for this repo | `.fornix/memories/main.jsonl` |

## NOT backed up (as of writing; ask the user)

- **Docker volumes**: `pmo_pgdata`, `n8n-flow_n8n_pg`, `n8n-flow_n8n_data`, `cython_ex_pgdata`, `pmo_ollama`. These are lost unless the
  user exported them (look in `Mac Reset Backup/` for `*.sql` dumps; restore with `psql`).
- `~/.hermes` (Hermes config, memory, sessions, cron), `~/.codex`, `~/.gemini`: only if the user copied them.
- Ollama / LM Studio models: download again when needed.

## Bootstrap (the user does this before Claude can run)

INSTALL.md steps 1–2:
1. Create the macOS account with the **same short username as before**. `~/.claude/projects/` folder names are derived from absolute paths.
2. Sign in to the Apple ID, turn on iCloud Drive → Desktop & Documents, and let it download.
3. `xcode-select --install` and Homebrew.
4. Unzip the Claude backup into `~` **before** the first `claude` run. A running Claude rewrites `~/.claude.json`.
5. Install Claude Code, then `cd ~/Desktop/mac-setup && claude`.

## Restore procedure (Claude)

Work through **INSTALL.md steps 3–10** with the user, one step at a time, reporting each result:

- **Step 3, `brew bundle --file=inventory/Brewfile`**: slow. The `mas` lines need App Store sign-in. Afterwards run
  `brew bundle check --file=inventory/Brewfile --verbose` and retry anything missing. Ask before uncommenting the manual-app casks.
- **Step 4, manual apps**: the user downloads them. Remind them of the CapsLockSwitcher `chmod +x` fix.
  The Gemini cask is `google-gemini`, **not** `gemini`.
- **Step 5, CLIs**: if the zip was restored, `~/.local/share/artcraft-cli/update.sh` exists. Install the ArtCraft CLIs per the global `~/.claude/CLAUDE.md`.
- **Step 6, configs**: ask the user for git name/email and set them with `git config --global`. Never write them into this repo.
- **Claude Code itself**: `claude mcp list` to check the restored MCP servers. Run `/plugin` and install anything in
  `~/.claude/settings.json` → `enabledPlugins` that's missing.
- **Project memory**: `.mcp.json` starts fornix with `uv`, which the Brewfile installs. Context sync is **off** on a fresh clone, because
  `.fornix/.sync-on` is gitignored. Run `/context-start-sync` if the user wants it.
- **Steps 7–9**: macOS defaults script, Dock and login items, `brew services start ollama postgresql@18`, sign-ins (the user does these).
- **Step 10**: run the checks and give the user a short list of what's done and what's still missing.

## Rules for this repo

- The repo is **public**. Never commit emails, tokens, usernames, absolute home paths, or private repo names.
  Scan before committing: `grep -rnIiE "/Users/|@gmail|ghp_|sk-|BEGIN .*PRIVATE" .`
- Commit or push only when the user asks.
- macOS `sed` is BSD: use `[[:space:]]`, not `\s`.
- To check whether something is in iCloud, query `NSURLUbiquitousItemIsUploadedKey` (via `osascript -l JavaScript`).
  Finder's `FXICloudDrive*` defaults and `du` are misleading.

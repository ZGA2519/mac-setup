# Mac inventory — snapshot 2026-12-01

A full list of the apps, CLI tools and config on this Mac (macOS 27.0, Apple Silicon), taken before a factory reset.
Secrets, credentials, personal data and machine paths have been removed.

| File | What's in it |
|------|--------------|
| [`applications.md`](applications.md) | All 44 apps in `/Applications`, with version and how each was installed (brew / App Store / manual) |
| [`Brewfile`](Brewfile) | 3 taps, 30 formulae, 11 casks, 11 App Store apps and 118 VS Code extensions, plus commented-out casks for 12 apps that were installed by hand |
| [`packages.md`](packages.md) | npm / pipx / uv / cargo global packages, `~/.local/bin` tools, brew services, LaunchAgents, login items, AI agent plugins and skills |
| [`vscode-extensions.txt`](vscode-extensions.txt) | VS Code extensions with versions |
| [`vscodium-extensions.txt`](vscodium-extensions.txt) | VSCodium extensions |
| [`macos-defaults.sh`](macos-defaults.sh) | Dark mode, trackpad, Dock, Finder and screenshot settings, plus the Dock app order |
| [`../configs/`](../configs) | Copies of the config files (see below) |
| [`../.zshrc`](../.zshrc) | The current `~/.zshrc` |

### Config files in `configs/`

| Path in repo | Goes to |
|---|---|
| `zsh/.zprofile` | `~/.zprofile` |
| `git/.gitconfig` | `~/.gitconfig` (add your `[user]` name/email back) |
| `git/ignore` | `~/.config/git/ignore` |
| `nvim/` | `~/.config/nvim/` (note: `init.lua` is empty, so `lua/config/lazy.lua` is never loaded; add `require("config.lazy")` to turn it on) |
| `ghostty/config.ghostty` | `~/Library/Application Support/com.mitchellh.ghostty/config.ghostty` |
| `vscode/` | `~/Library/Application Support/Code/User/` |
| `vscodium/` | `~/Library/Application Support/VSCodium/User/` |
| `gh/config.yml` | `~/.config/gh/config.yml` |
| `claude/settings.json`, `claude/CLAUDE.md` | `~/.claude/` |

## Restore on the fresh Mac

```bash
# 1. Command Line Tools + Homebrew
xcode-select --install
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
eval "$(/opt/homebrew/bin/brew shellenv)"

# 2. Clone this repo
git clone https://github.com/ZGA2519/mac-setup.git && cd mac-setup

# 3. Everything brew can install (sign in to the App Store first for the mas apps)
brew bundle --file=inventory/Brewfile

# 4. Global packages
npm i -g @lmaksym/agent-mem rea-agents vercel
pipx install mlx-whisper
uv tool install browser-use
cargo install create-tauri-app tauri-cli@1.6.6
curl -fsSL https://claude.ai/install.sh | bash        # Claude Code

# 5. Configs + macOS preferences
cp .zshrc ~/.zshrc && cp configs/zsh/.zprofile ~/
mkdir -p ~/.config/git && cp configs/git/.gitconfig ~/ && cp configs/git/ignore ~/.config/git/
cp -R configs/nvim ~/.config/
bash inventory/macos-defaults.sh

# 6. Services
brew services start ollama
brew services start postgresql@18

# 7. Sign back in
gh auth login; docker login; codex login; claude   # then re-add Claude plugins/skills
```

Then install the **manual** apps from [`applications.md`](applications.md): the ArtCraft apps (ArtCraft Launcher), Agency Agents, Bionic, CapsLockSwitcher, Horizon, Sill, Vorssaint. You can also uncomment their casks in the Brewfile for the ones brew has.

The older `../setup.sh` is still here. It installs a smaller, work-only set of apps.

## ⚠️ Back these up BEFORE resetting (not in this repo)

This repo is **public**, so none of the following was copied. Back them up somewhere private (external drive / iCloud / private repo):

- [ ] **Files**: `~/Desktop` (2.1 GB), `~/Downloads` (0.9 GB), `~/Movies`, `~/Music`, `~/Documents`
- [ ] **Uncommitted git work**: `~/Desktop/pmo` has 6 uncommitted changes. Commit and push them, or copy the folder
- [ ] **Local AI models** (optional; you can download them again): LM Studio `~/.lmstudio` (14 GB), Ollama `~/.ollama/models` (1.8 GB)
- [ ] **Shell history**: `~/.zsh_history` (may contain secrets, so keep it private)
- [ ] **Credentials and logins**: `gh`, Docker, Codex (`~/.codex/auth.json`), Claude, Gemini, Tailscale, Jump Desktop, Infisical. You will sign in again; make sure you have passwords/2FA available
- [ ] **Agent data** you may want to keep: `~/.claude` (projects, memory, skills), `~/.codex`, `~/.hermes`, `~/.agency-agents`, `~/.gemini`
- [ ] **VS Code MCP config** `~/Library/Application Support/Code/User/mcp.json` (points to a local `context-system` server)
- [ ] **Browser data**: Chrome / Safari bookmarks and passwords. Check that sync is on
- [ ] **Postgres**: only the default databases exist, so nothing to export
- [ ] **SSH**: no private keys in `~/.ssh` (only `known_hosts` / `authorized_keys`), so nothing to export

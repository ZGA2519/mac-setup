# Installation guide — rebuilding this Mac from scratch

Step-by-step install for **every** app, tool and config listed in [`inventory/`](inventory/README.md)
(snapshot 2026-12-01, macOS 27, Apple Silicon). Work top to bottom. Each step can be run again safely.

> Before wiping the old Mac, work through the **backup checklist** in
> [`inventory/README.md`](inventory/README.md) (bottom section).

---

## 1. First boot

1. Finish macOS setup and **sign in to your Apple ID**.
2. Open **App Store** and sign in (the Mac App Store apps in step 3 need this).
3. Open **Terminal** and install the Command Line Tools and Homebrew:

```bash
xcode-select --install
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
echo 'eval "$(/opt/homebrew/bin/brew shellenv)"' >> ~/.zprofile
eval "$(/opt/homebrew/bin/brew shellenv)"
```

## 2. Get this repo (and your Claude Code data)

Turn on iCloud Drive → **Desktop & Documents** and let it download first. iCloud brings `~/Desktop/mac-setup` back on its own.

```bash
if [ -d ~/Desktop/mac-setup/.git ]; then
  cd ~/Desktop/mac-setup && git pull              # restored by iCloud: just update it
else
  mkdir -p ~/Desktop && git clone https://github.com/ZGA2519/mac-setup.git ~/Desktop/mac-setup
  cd ~/Desktop/mac-setup
fi

# Claude Code data (skills, agents, memory, MCP servers): restore BEFORE the first `claude` run
cd ~ && unzip -o ~/Library/Mobile\ Documents/com~apple~CloudDocs/Mac\ Reset\ Backup/claude-backup-2026-12-01.zip
curl -fsSL https://claude.ai/install.sh | bash
cd ~/Desktop/mac-setup && claude                  # then say: "restore my Mac" (see CLAUDE.md)
```

> Use the **same macOS short username** as the old Mac. Claude Code stores project memory under folders named after
> absolute paths (`~/.claude/projects/-Users-<name>-…`), so keeping the same username keeps the restored data working.

## 3. Everything Homebrew can install (one command)

```bash
brew bundle --file=inventory/Brewfile
```

This installs, in order:

| Group | Items |
|-------|-------|
| **Taps** | `electrikmilk/cherri`, `nohackjustnoobb/tap`, `steipete/tap` |
| **CLI tools** (30) | bat, cloudflared, python@3.14, cython, eza, ffmpeg, fzf, gh, hl, mas, mole, neovim, node@24, ollama, openjdk@25, pipx, pnpm, postgresql@18, pv, ripgrep, rust, starship, thefuck, tmux, tree, uv, whisper.cpp, zoxide, cherri, remindctl |
| **Apps (casks)** (11) | Antigravity CLI, Blender, Codex, DBeaver Community, Ghostty, Google Chrome, Mos, ngrok, Open Mission Control, Visual Studio Code, VSCodium |
| **Mac App Store** (11) | Adblock Plus, Amphetamine, Hush, Keynote, LINE, Noir, Numbers, Pages, RunCatNeo, Wayback Machine, Yoink |
| **VS Code extensions** (118) | see [`inventory/vscode-extensions.txt`](inventory/vscode-extensions.txt) |

**Optional:** to have brew install some of the step 4 apps as well, uncomment their `cask` lines at the bottom of the Brewfile before you run it.

VSCodium extensions (not covered by the Brewfile):

```bash
xargs -n1 codium --install-extension < inventory/vscodium-extensions.txt
```

## 4. Apps installed by hand

These were **not** installed with Homebrew. Use the brew command where there is one; otherwise download the app.

| App | What it is | Install |
|-----|------------|---------|
| **Claude** | Anthropic desktop app | `brew install --cask claude` · [claude.com/download](https://claude.com/download) |
| **Docker** | Docker Desktop | `brew install --cask docker-desktop` · [docker.com](https://www.docker.com/products/docker-desktop) |
| **Discord** | Chat | `brew install --cask discord` · [discord.com](https://discord.com/) |
| **Gemini** | Google Gemini desktop | `brew install --cask google-gemini` · [gemini.google](https://gemini.google/) ⚠️ *not* `gemini` (that cask is a duplicate-file cleaner) |
| **Godot** | Game engine | `brew install --cask godot` · [godotengine.org](https://godotengine.org/) |
| **Jump Desktop Connect** | Remote desktop host | `brew install --cask jump-desktop-connect` · [jumpdesktop.com/connect](https://jumpdesktop.com/connect/) |
| **Microsoft Teams** | Meetings / chat | `brew install --cask microsoft-teams` |
| **Roblox** / **Roblox Studio** | Game player / editor | `brew install --cask roblox robloxstudio` · [create.roblox.com](https://create.roblox.com/) |
| **Tailscale** | Mesh VPN | `brew install --cask tailscale-app` · [tailscale.com](https://tailscale.com/) |
| **Bionic** | LM Studio's AI agent app | Download from [lmstudio.ai](https://lmstudio.ai/) (`brew install --cask lm-studio` if you also want LM Studio) |
| **ArtCraft Launcher** | Installs the ArtCraft suite | Download from [getartcraft.com](https://getartcraft.com/), then use it to install **DeckCraft, FigCraft, FilmCraft, GridCraft, PdfCraft, PhotoCraft, VectorCraft, WordCraft** |
| **Agency Agents** | Agent desktop app | Download from [agencyagents.app](https://agencyagents.app) |
| **Horizon** | Minecraft launcher | Download from [playhorizon.dev](https://playhorizon.dev) |
| **CapsLockSwitcher** | Caps Lock switches keyboard layouts | [github.com/doasync/CapsLockSwitcher/releases](https://github.com/doasync/CapsLockSwitcher/releases) — if it won't launch after unzipping, run `chmod +x /Applications/CapsLockSwitcher.app/Contents/MacOS/*` |
| **Sill** | Menu bar utility | [github.com/Saffsanity/sill/releases](https://github.com/Saffsanity/sill/releases) |
| **Vorssaint** | Notch / menu bar utilities | [github.com/vorssaint/vorssaint-utils/releases](https://github.com/vorssaint/vorssaint-utils/releases) |

Apple's Keynote, Numbers and Pages come from the Mac App Store (step 3). Safari is built in.

## 5. Command-line tools outside Homebrew

```bash
# Global packages
npm i -g @lmaksym/agent-mem rea-agents vercel
pipx install mlx-whisper
uv tool install browser-use
uv python install 3.11
cargo install create-tauri-app tauri-cli@1.6.6

# AI agents
curl -fsSL https://claude.ai/install.sh | bash                          # Claude Code
curl -fsSL https://hermes-agent.nousresearch.com/install.sh | bash      # Hermes agent (NousResearch)

# Optional: git-lfs / git-xet (your .gitconfig has filters for them, but they weren't installed)
# brew install git-lfs git-xet
```

**ArtCraft CLIs** (`cadcraft-cli`, `photocraft-cli`, … 14 in total, in `~/.local/bin`): the ArtCraft apps install them.
After you restore `~/.local/share/artcraft-cli/` from backup, update them all with:

```bash
bash ~/.local/share/artcraft-cli/update.sh "$(mktemp -d)"
```

**LM Studio CLI** (`lms`, in `~/.lmstudio/bin`) is set up by LM Studio / Bionic on first launch.

## 6. Config files

```bash
cd ~/Desktop/mac-setup

# Shell
cp .zshrc ~/.zshrc
cp configs/zsh/.zprofile ~/.zprofile

# Git (then add your identity back)
mkdir -p ~/.config/git
cp configs/git/.gitconfig ~/.gitconfig
cp configs/git/ignore ~/.config/git/ignore
git config --global user.name  "<your name>"
git config --global user.email "<your email>"

# Neovim
mkdir -p ~/.config && cp -R configs/nvim ~/.config/

# Ghostty
mkdir -p ~/Library/Application\ Support/com.mitchellh.ghostty
cp configs/ghostty/config.ghostty ~/Library/Application\ Support/com.mitchellh.ghostty/

# VS Code
VS=~/Library/Application\ Support/Code/User
mkdir -p "$VS/snippets"
cp configs/vscode/settings.json configs/vscode/keybindings.json "$VS/"
cp configs/vscode/snippets/*.json "$VS/snippets/"

# VSCodium
VC=~/Library/Application\ Support/VSCodium/User
mkdir -p "$VC"
cp configs/vscodium/settings.json configs/vscodium/keybindings.json "$VC/"

# GitHub CLI
mkdir -p ~/.config/gh && cp configs/gh/config.yml ~/.config/gh/

# Claude Code
mkdir -p ~/.claude && cp configs/claude/settings.json configs/claude/CLAUDE.md ~/.claude/

source ~/.zshrc
```

Then, in Claude Code, run `/plugin` and install any plugin listed in `settings.json` (`enabledPlugins`) that is missing.
Your user **skills** and **agents** (`~/.claude/skills`, `~/.claude/agents`) come back from your `~/.claude` backup.

## 7. macOS settings, Dock, login items

```bash
bash inventory/macos-defaults.sh
```

This sets dark mode, tap-to-click, three-finger drag, trackpad speed, Dock size with recent apps hidden, the Finder path bar and list view, and saves screenshots to `~/Downloads`.

Then do these by hand:

- **Dock order:** Safari · Ghostty · VSCodium · Claude · Discord · System Settings · ArtCraft Launcher
- **Login items** (System Settings → General → Login Items): Vorssaint, RunCatNeo, Tailscale, Sill
- **Permissions**: grant Accessibility / Screen Recording / Automation when the apps ask (Mos, Vorssaint, CapsLockSwitcher, Sill, Open Mission Control, Amphetamine)

## 8. Background services

```bash
brew services start ollama
brew services start postgresql@18
```

Pull back any Ollama / LM Studio models you need, or restore `~/.ollama/models` and `~/.lmstudio` from backup.

## 9. Sign back in

| Tool | How |
|------|-----|
| GitHub CLI | `gh auth login` |
| Docker | open Docker Desktop, or `docker login` |
| Claude Code | `claude` (follow the login prompt) |
| Codex | `codex login` |
| Hermes | `hermes setup` (or restore `~/.hermes` from backup) |
| Vercel | `vercel login` |
| ngrok | `ngrok config add-authtoken <token>` |
| Tailscale, Jump Desktop Connect, Teams, Discord, LINE, Chrome | sign in inside each app |

## 10. Check it worked

```bash
brew bundle check --file=inventory/Brewfile --verbose   # lists anything missing
code --list-extensions | wc -l                          # expect 118
mas list | wc -l                                        # expect 11
brew services list                                      # ollama + postgresql@18 started
ls /Applications | wc -l                                # compare with inventory/applications.md
```

---

### Known quirks carried over from the old setup

- `~/.config/nvim/init.lua` is **empty**, so lazy.nvim and the plugins never load. To turn them on, add `require("config.lazy")` to it.
- `.zshrc` still has lines for **Antigravity IDE** and **AsyncAPI** completions, but neither tool is installed. The lines are harmless (they're skipped when the files are missing).
- **Steam** and **HeyClicky** were login items on the old Mac, but neither app was installed any more.

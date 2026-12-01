# CLI tools, packages and background services

## Homebrew formulae you installed (`brew leaves`)

```
bat
cloudflared
cython
electrikmilk/cherri/cherri
eza
ffmpeg
fzf
gh
hl
mas
mole
neovim
node@24
ollama
openjdk@25
pipx
pnpm
postgresql@18
pv
ripgrep
rust
starship
steipete/tap/remindctl
thefuck
tmux
tree
uv
whisper.cpp
zoxide
```

## Homebrew taps

```
electrikmilk/cherri
nohackjustnoobb/tap
steipete/tap
```

## Homebrew casks

```
antigravity-cli
blender
codex
dbeaver-community
ghostty
google-chrome
mos
ngrok
openmissioncontrol
visual-studio-code
vscodium
```

## npm global (`npm ls -g --depth=0`)

```
/opt/homebrew/lib
├── @lmaksym/agent-mem@0.1.1
├── corepack@0.35.0
├── npm@11.17.0
├── rea-agents@6.4.0
└── vercel@60.1.3

```
Restore: `npm i -g @lmaksym/agent-mem rea-agents vercel`

## pipx

```
mlx-whisper 0.4.3
```
Restore: `pipx install mlx-whisper`

## uv tools

```
browser-use v0.13.7
- browser
- browser-use
- browser-use-tui
- browseruse
- bu
```
Restore: `uv tool install browser-use`

## cargo

```
create-tauri-app v4.8.0:
    cargo-create-tauri-app
tauri-cli v1.6.6:
    cargo-tauri
```
Restore: `cargo install create-tauri-app tauri-cli@1.6.6`

## Binaries in `~/.local/bin` (installed by their own installers)

```
cadcraft-cli
claude
cua-driver
deckcraft-cli
designcraft-cli
effectcraft-cli
figcraft-cli
filmcraft-cli
gridcraft-cli
hermes
hermes-acp
hermes-agent
lightcraft-cli
mlx_whisper
pdfcraft-cli
photocraft-cli
python3.11
soundcraft-cli
texturecraft-cli
vectorcraft-cli
wordcraft-cli
```
- `claude` — Claude Code (`curl -fsSL https://claude.ai/install.sh | bash`)
- `*craft-cli` — ArtCraft CLIs (installed by the ArtCraft Launcher / `~/.local/share/artcraft-cli/update.sh`)
- `hermes*` — Hermes agent (also runs the `ai.hermes.gateway` LaunchAgent)
- `mlx_whisper` — from pipx; `python3.11` — from uv
- `cua-driver` — computer-use driver

## Background services

```
Name          Status User  File
cloudflared   none                  
ollama        started         $USER ~/Library/LaunchAgents/sh.brew.ollama.plist
postgresql@18 started         $USER ~/Library/LaunchAgents/sh.brew.postgresql@18.plist
```

User LaunchAgents (`~/Library/LaunchAgents`):

```
ai.hermes.gateway.plist
com.google.GoogleUpdater.wake.plist
com.google.keystone.agent.plist
com.google.keystone.xpcservice.plist
sh.brew.ollama.plist
sh.brew.postgresql@18.plist
```

## Login items

```
Steam, Vorssaint, RunCatNeo, Tailscale, HeyClicky, Sill
```
(Steam and HeyClicky are listed as login items but are no longer installed.)

## AI agent tooling

- **Claude Code** plugins: see `configs/claude/settings.json` (`enabledPlugins`, `extraKnownMarketplaces`)
- **Claude Code** user skills (`~/.claude/skills`): brag-slim, embedded-captions, faceless-explainer, figma, find-skills, general-video, hyperframes, hyperframes-animation, hyperframes-audio, hyperframes-cli, hyperframes-core, hyperframes-creative, hyperframes-keyframes, hyperframes-registry, impeccable, media-use, motion-graphics, music-to-video, pr-to-video, product-launch-video, remotion-to-hyperframes, reverse-engineer-anything, slideshow, synced, talking-head-recut, vision-expert
- **Claude Code** user agents (`~/.claude/agents`): impeccable-asset-producer, impeccable-documenter, impeccable-finish-reviewer, impeccable-manual-edit-applier
- **Codex** enabled plugins: browser@openai-bundled, visualize@openai-bundled, sites@openai-bundled, documents@openai-primary-runtime, pdf@openai-primary-runtime, spreadsheets@openai-primary-runtime, presentations@openai-primary-runtime, template-creator@openai-primary-runtime, google-calendar@openai-curated, slack@openai-curated, agentic-sdlc@claude-cowork, anthropic-skills@claude-cowork, caveman@claude-cowork, context7@claude-cowork, cowork-plugin-management@claude-cowork, data@claude-cowork, design@claude-cowork, desktop-commander@claude-cowork, engineering@claude-cowork, figma@claude-cowork, playwright-skill@claude-cowork, ponytail@claude-cowork, productivity@claude-cowork
- Other agent dirs in `~`: .agency-agents, .agents, .codex, .copilot, .gemini, .hermes, .hyperframes, .impeccable, .lmstudio, .ollama

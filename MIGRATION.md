# Moving to a new Mac

Snapshot taken 2027-01-01 from the old machine.

## 1. Bootstrap

```sh
xcode-select --install
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
git clone git@github.com:trunghieu99tt/dotfiles.git ~/code/dotfiles
cd ~/code/dotfiles
brew bundle --file=Brewfile   # formulae, casks, VS Code extensions, go tools, uv tools, global npm packages
./install.sh --dry && ./install.sh
```

`brew bundle` needs `nvm` first for the `npm` lines to land in the right Node.
Install nvm, then `nvm install 22` before running it.
Node 22.19.0 was in use.
Go was 1.25.0 in `~/sdk/go1.25.0` (`go install golang.org/dl/go1.25.0@latest && go1.25.0 download`).
Rust via rustup (`curl https://sh.rustup.rs -sSf | sh`).

## 2. Things NOT in this repo (secrets and logins)

- `~/.zshrc.local` - sourced by `.zshrc`, untracked. Put `export VNPAY_API_KEY=...` here.
  The old key was pasted into a chat transcript while preparing this snapshot, so rotate it.
- `~/.ssh` (id_ed25519) - copy over securely or generate a new key and add it to GitHub.
- `gh auth login`, `claude` (login), `codex login`, Copilot login (`~/.config/github-copilot`), Cursor, Gemini.
- `~/.claude.json` holds the MCP server `cra` (stdio, `/Applications/Cra.app/Contents/MacOS/Cra --mcp "~/Library/Application Support/Cra/mcp.sock"`). Re-add after installing Cra.app.
- Paths hardcode `/Users/trunghieunguyen` (Claude hooks, `.zshrc` GOROOT). Keep the same username or search and replace.

## 3. AI tool restore

Claude Code (`ai/claude/settings.json` is symlinked):
- Marketplaces and plugins are declared in settings.json and reinstall on first launch.
  Enabled: ponytail, taste-skill, pstack (cursor-plugins), impeccable, mattpocock-skills (claude-plugins-official).
- Skills in `~/.agents/skills` (about 100, source repos listed in `ai/agents/skill-lock.json`, mostly `backnotprop/pstack` and `mattpocock/skills`).
  Reinstall with `npx skills add <source>` per source, or `npx skills` and pick the agents.
  `~/.claude/skills/*` are symlinks into `~/.agents/skills`.
- Hooks call herdr scripts (`~/.claude/hooks/herdr-agent-state.sh`, same for codex/cursor/copilot).
  Herdr regenerates them when its integration is installed, so they are not tracked.
- Custom skills written by hand live in `ai/skills/` (create-wiki, review-diff, walkthrough, incremental-implementation).

Codex: `ai/codex/config.toml` (model, plugins, trusted projects, desktop theme) and `AGENTS.md`.
Copilot CLI: `ai/copilot/settings.json`. Model/effort defaults only.
Cursor, Gemini/Antigravity, Pi, opencode skills: all auth and state, not tracked.
Re-run their installers and sign in.

## 4. Apps not in the Brewfile (install manually)

Ardia, BetterDisplay, ChatGPT, Claude, Cra, Cursor, Discord, Google Chrome Dev, iTerm, LearnHarness,
Microsoft Teams, Microsoft To Do, Negative, Notion, Notion Calendar, OpenIDEA, Paseo, ProtonVPN,
Rex, Slack, T3 Code (Beta), Telegram, Tor Browser, uTorrent Web, VLC, WhatsApp, Xcode, Zalo,
Zed Preview, zoom.us, JetBrains Toolbox (GoLand, IntelliJ), VS Code Insiders.
Also yabai and sketchybar via the taps in the Brewfile (`brew install asmvik/formulae/yabai felixkratz/formulae/sketchybar`) if you still use them; they are not currently installed as leaves.

## 5. Repos in ~/code with work that only exists on the old machine

Unpushed commits (push before leaving):
- `job-finder` - no remote, 13 commits
- `dgroupify` - no remote, 2 commits
- `WhoWroteThisShitV2` - 31 commits ahead of origin
- `Linkwell` - 1 commit ahead

Uncommitted changes: `tech-dispatch` (no remote, 9 files), `WhoWroteThisShit`, `taskwheel`, and several forks.
Commit, stash or archive them.
Not everything in `~/Documents`, `~/Downloads`, `~/Desktop`, `~/code/temp` and Ollama models (`~/.ollama`) is covered here. Copy those by hand.
Clone list: `git remote -v` in each `~/code/*` directory, or AirDrop the folders you need.

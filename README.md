# dotfiles

My Mac setup. The files live in `~/.dotfiles`, and each program reads its file through a link. Edit a file once and the program sees the change.

| File | Linked from | What it sets |
| --- | --- | --- |
| `zsh/.zshrc` | `~/.zshrc` | shell, aliases, plugins |
| `git/.gitconfig` | `~/.gitconfig` | Git name, email and defaults |
| `starship/starship.toml` | `~/.config/starship.toml` | prompt |
| `ghostty/config.ghostty` | `~/.config/ghostty/config.ghostty` | terminal |
| `agents/AGENTS.md` | `~/.claude/CLAUDE.md` and `~/.codex/AGENTS.md` | rules for Claude Code and Codex |
| `Brewfile` | not linked | apps and tools to install |

## Set up a new Mac

These steps are for an Apple silicon Mac. Run them in order in Terminal.

### 1. Install Homebrew

Homebrew installs everything else. This also installs Git.

```bash
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
```

Then let the shell find it, now and in new windows:

```bash
echo 'eval "$(/opt/homebrew/bin/brew shellenv)"' >> ~/.zprofile
eval "$(/opt/homebrew/bin/brew shellenv)"
```

### 2. Get this repo

Use HTTPS, because a new Mac has no SSH key yet.

```bash
git clone https://github.com/akarki2005/dotfiles.git ~/.dotfiles
```

### 3. Install the apps and tools

```bash
brew bundle --file ~/.dotfiles/Brewfile
```

If one item fails, fix it and run the command again. It skips what is already installed.

### 4. Link the files

```bash
mkdir -p ~/.config/ghostty ~/.claude ~/.codex
ln -s ~/.dotfiles/zsh/.zshrc ~/.zshrc
ln -s ~/.dotfiles/git/.gitconfig ~/.gitconfig
ln -s ~/.dotfiles/starship/starship.toml ~/.config/starship.toml
ln -s ~/.dotfiles/ghostty/config.ghostty ~/.config/ghostty/config.ghostty
ln -s ~/.dotfiles/agents/AGENTS.md ~/.claude/CLAUDE.md
ln -s ~/.dotfiles/agents/AGENTS.md ~/.codex/AGENTS.md
```

`File exists` means the Mac already has that file. Nothing was overwritten. Rename the old file, for example `mv ~/.zshrc ~/.zshrc.old`, then run that `ln` line again.

### 5. Connect to GitHub

Sign in. Choose SSH, and let it create and upload a key.

```bash
gh auth login
```

Then switch this repo to SSH, so you can push:

```bash
git -C ~/.dotfiles remote set-url origin git@github.com:akarki2005/dotfiles.git
```

### 6. Bring over what isn't here

This repo is public, so private files stay out. Copy them from the old Mac if you need them:

- `~/.zshrc.local`: settings for one machine, and secrets. `.zshrc` loads it if it exists.
- `~/.ssh/config`: SSH shortcuts to other machines.

Open OrbStack, VS Code and Claude Code once each to finish their setup and sign in.

### 7. Check it

Open Ghostty, then run:

```bash
ls -l ~/.zshrc ~/.gitconfig ~/.config/starship.toml ~/.config/ghostty/config.ghostty ~/.claude/CLAUDE.md ~/.codex/AGENTS.md
brew bundle check --no-upgrade --verbose --file ~/.dotfiles/Brewfile
ssh -T git@github.com
```

- Each of the six files should point into `~/.dotfiles`.
- Homebrew should say the dependencies are satisfied.
- GitHub should greet you by username.

## Change something later

Edit the file in `~/.dotfiles`, then commit and push. On another Mac, run `git -C ~/.dotfiles pull`.

If you install a new tool with Homebrew, add it to `Brewfile`, or the next Mac won't get it.

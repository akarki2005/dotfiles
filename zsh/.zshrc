# ~/.zshrc

# --- PATH ---
export PATH="$HOME/.local/bin:$PATH"

# --- History ---
HISTFILE=~/.zsh_history
HISTSIZE=50000
SAVEHIST=50000
setopt SHARE_HISTORY HIST_IGNORE_DUPS HIST_IGNORE_SPACE

# --- Completion ---
autoload -Uz compinit && compinit

# --- Aliases ---
alias configure='nano ~/.zshrc'
alias save='source ~/.zshrc'
alias ..='cd ..'

alias gs='git status'
alias ga='git add'
alias gcm='git commit -m'
alias gcb='git checkout -b'
alias gp='git push'

alias dev='cd ~/Development'
alias doc='cd ~/Documents'

# --- Functions ---
mkcd() { mkdir -p -- "$1" && cd -- "$1"; }

# --- Colors ---
export CLICOLOR=1

# --- Prompt and plugins ---
eval "$(starship init zsh)"
source $(brew --prefix)/share/zsh-autosuggestions/zsh-autosuggestions.zsh
source $(brew --prefix)/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh

# --- Local (secrets, machine-specific; not committed) ---
[[ -f ~/.zshrc.local ]] && source ~/.zshrc.local
export PATH="/Applications/Ghostty.app/Contents/MacOS:$PATH"

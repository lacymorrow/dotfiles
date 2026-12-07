# Interactive shell configuration
# Only runs for interactive shells. Login setup (PATH, env) is in .zprofile.

# Exit early for non-interactive shells (e.g. opencode shell mode)
if [[ ! -o interactive ]]; then
  return
fi

# Initialize completions, rebuilding the cache at most once a day.
# -u skips the prompt about Homebrew's group-writable completion dirs.
autoload -Uz compinit
# Prune dangling Homebrew completion symlinks (left by uninstalled formulae)
rm -f -- /opt/homebrew/share/zsh/site-functions/*(N-@) 2>/dev/null
if [[ -n ~/.zcompdump(#qN.mh+24) ]]; then
  compinit -u
else
  compinit -C -u
fi

# Must run after compinit -u: bashcompinit runs a prompting compinit if compdef
# is missing, and _bun/nvm call compdef. Loaded earlier, they prompted at login.
autoload -U +X bashcompinit && bashcompinit
[ -s "$HOME/.bun/_bun" ] && source "$HOME/.bun/_bun"
[ -n "$NVM_DIR" ] && [ -s "$NVM_DIR/bash_completion" ] && source "$NVM_DIR/bash_completion"

# Shell behavior
setopt AUTO_CD              # Change to directory just by typing directory name
setopt GLOB_STAR_SHORT      # Enable ** for recursive globbing
setopt HIST_VERIFY          # Show expanded history command before executing
setopt SHARE_HISTORY        # Share history between sessions
setopt APPEND_HISTORY       # Append to history file
setopt INC_APPEND_HISTORY   # Add commands to history immediately
setopt HIST_IGNORE_DUPS     # Don't record duplicate commands
setopt HIST_IGNORE_SPACE    # Don't record commands starting with space
setopt HIST_REDUCE_BLANKS   # Remove extra blanks from commands
setopt HIST_FIND_NO_DUPS    # Don't show duplicates when searching history
setopt HIST_EXPIRE_DUPS_FIRST # Delete duplicates first when HISTFILE fills up
setopt EXTENDED_HISTORY      # Write timestamp to history
setopt CORRECT              # Enable command correction
setopt COMPLETE_IN_WORD     # Complete from both ends of word
setopt ALWAYS_TO_END        # Move cursor to end after completion

# Use bash-style word boundaries so Option+Backspace matches macOS behavior
autoload -U select-word-style
select-word-style bash

# History
HISTFILE=~/.zsh_history
HISTSIZE=32768
SAVEHIST=32768

# Key bindings (emacs-style)
bindkey -e

# Word navigation (Option+Arrow / Ctrl+Arrow)
bindkey "^[OC" forward-word         # Option+Right Arrow
bindkey "^[OD" backward-word        # Option+Left Arrow
bindkey "^[[1;5C" forward-word      # Ctrl+Right Arrow
bindkey "^[[1;5D" backward-word     # Ctrl+Left Arrow

# Word deletion
bindkey "^[^?" backward-kill-word   # Option+Backspace
bindkey "^W" backward-kill-word     # Ctrl+W
bindkey "^[d" kill-word             # Option+Delete

# Fix for different terminal emulators
bindkey "^[[3~" delete-char         # Delete key
bindkey "^[3;5~" kill-word          # Ctrl+Delete

# History search (Up/Down arrows search based on current input)
bindkey '^[[A' history-beginning-search-backward  # Up arrow
bindkey '^[[B' history-beginning-search-forward   # Down arrow
bindkey '^P' history-beginning-search-backward    # Ctrl+P
bindkey '^N' history-beginning-search-forward     # Ctrl+N

# Git completion for 'g' alias (if defined in .aliases)
if type git &>/dev/null && [ -f ~/.aliases ]; then
  compdef g=git 2>/dev/null
fi

# Starship prompt (install: brew install starship)
if command -v starship &>/dev/null; then
  eval "$(starship init zsh)"
fi

# OpenClaw completions
[ -f "$HOME/.openclaw/completions/openclaw.zsh" ] && \
  source "$HOME/.openclaw/completions/openclaw.zsh"

# Lacy Shell (optional — skipped cleanly if not installed)
if [ -d "$HOME/.lacy" ]; then
  [ -f "$HOME/.lacy/lacy.plugin.zsh" ] && source "$HOME/.lacy/lacy.plugin.zsh"
  [ -d "$HOME/.lacy/bin" ] && export PATH="$HOME/.lacy/bin:$PATH"
fi

# Lacy Shell
source /Users/lmorrow@crocs.com/.lacy/lacy.plugin.zsh

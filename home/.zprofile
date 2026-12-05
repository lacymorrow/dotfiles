# Zsh login shell — shared setup + zsh-specific plugins/completions

# Shared login setup (PATH, tools, dotfiles)
[ -f "$HOME/.shell_common" ] && . "$HOME/.shell_common"

# Everything below is zsh-only (completions, plugins). Paperclip's ssh runs source this
# file under POSIX sh to get PATH; a zsh-only line there is a fatal parse error (LAC-5396).
[ -n "$ZSH_VERSION" ] || return 0

# Backwards compat for bash completions in zsh
autoload -U +X bashcompinit && bashcompinit

# Zsh plugins (installed via Homebrew)
if [ -n "$HOMEBREW_PREFIX" ]; then
    [ -f "$HOMEBREW_PREFIX/share/zsh-autosuggestions/zsh-autosuggestions.zsh" ] && \
        source "$HOMEBREW_PREFIX/share/zsh-autosuggestions/zsh-autosuggestions.zsh"

    [ -f "$HOMEBREW_PREFIX/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh" ] && \
        source "$HOMEBREW_PREFIX/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh"

    FPATH="$HOMEBREW_PREFIX/share/zsh-completions:$FPATH"
fi

# Bun zsh completions
[ -s "$HOME/.bun/_bun" ] && source "$HOME/.bun/_bun"

# Deno completions
fpath=(~/.zsh $fpath)

# Fleet rule 13: email send gate must shadow the real gog/himalaya.
# Keep this LAST so nothing else can get in front of it on PATH.
[ -d "$HOME/.openclaw/guards/bin" ] && export PATH="$HOME/.openclaw/guards/bin:$PATH"

## Defines both bash and zsh options
if [[ -f ~/.commonrc ]]; then
    . ~/.commonrc
fi
if [[ -f ~/.zshrc.misc ]]; then
    . ~/.zshrc.misc
fi

test -e /Users/rchossart/.iterm2_shell_integration.zsh && source /Users/rchossart/.iterm2_shell_integration.zsh || true

[[ -d $HOME/.npm-global/bin ]] && export PATH="$PATH:$HOME/.npm-global/bin"

alias cx='mkdir -p ~/git/claude-onshots && cd ~/git/claude-oneshots && claude'

# Worktrunk
if command -v wt >/dev/null 2>&1; then eval "$(command wt config shell init zsh)"; fi

# uv
if [[ -e "$HOME/.local/bin/env" ]]; then . "$HOME/.local/bin/env"; fi

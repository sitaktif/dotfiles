## Defines both bash and zsh options
if [[ -f ~/.commonrc ]]; then
    . ~/.commonrc
fi
[[ -e "$HOME/.cargo/env" ]] && . "$HOME/.cargo/env"

# Worktrunk
if command -v wt >/dev/null 2>&1; then eval "$(command wt config shell init bash)"; fi

# uv
if [[ -e "$HOME/.local/bin/env" ]]; then . "$HOME/.local/bin/env"; fi

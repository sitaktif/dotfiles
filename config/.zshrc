## Defines both bash and zsh options
if [[ -f ~/.commonrc ]]; then
    . ~/.commonrc
fi
if [[ -f ~/.zshrc.misc ]]; then
    . ~/.zshrc.misc
fi

# This is slow. Given how often I use conda, I can just activate it manually when needed.
#
# # >>> conda initialize >>>
# # !! Contents within this block are managed by 'conda init' !!
# __conda_setup="$('/Users/rchossart/miniconda3/bin/conda' 'shell.zsh' 'hook' 2> /dev/null)"
# if [ $? -eq 0 ]; then
#     eval "$__conda_setup"
# else
#     if [ -f "/Users/rchossart/miniconda3/etc/profile.d/conda.sh" ]; then
#         . "/Users/rchossart/miniconda3/etc/profile.d/conda.sh"
#     else
#         export PATH="/Users/rchossart/miniconda3/bin:$PATH"
#     fi
# fi
# unset __conda_setup
# # <<< conda initialize <<<

test -e /Users/rchossart/.iterm2_shell_integration.zsh && source /Users/rchossart/.iterm2_shell_integration.zsh || true
export PATH="$PATH:$HOME/.npm-global/bin"

alias cx='cd ~/geo/claude-oneshots && claude'

if command -v wt >/dev/null 2>&1; then eval "$(command wt config shell init zsh)"; fi

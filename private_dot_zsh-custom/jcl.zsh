export LESS="-FXR"
export PAGER=less
export EDIT=vi
export EDITOR=vi

test -e "${HOME}/.iterm2_shell_integration.zsh" && source "${HOME}/.iterm2_shell_integration.zsh"

[ -z "$INITIAL_PATH" ] && export INITIAL_PATH=$PATH

export PATH=".:$HOME/.local/bin:$PATH"

export HOMEBREW_AUTO_UPDATE_SECS=86400

which lesspipe >/dev/null && eval `lesspipe`

export PICO_SDK_PATH=$HOME/git/pico-sdk

function gh
{
    /usr/bin/git --git-dir=$HOME/.home/ --work-tree=$HOME "$@"
}

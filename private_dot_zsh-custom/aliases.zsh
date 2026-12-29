alias ll='ls -ahltp --color=always $@'
alias ls='ls -p --color=always'
alias l.='ls -p --color=always -d $@ .[\ -\~]*'

alias kicad-cli="/Users/littlej/moar/Apps/KiCad/KiCad.app/Contents/MacOS/kicad-cli"

osx_code="/Applications/Visual Studio Code.app/Contents/Resources/app/bin/code"
if [ -f "$osx_code" ]; then
    alias code=\"$osx_code\"
else
    alias code="${VSCODE_GIT_ASKPASS_NODE%/*}/bin/remote-cli/code"
fi

alias load-idf="source /Users/littlej/.espressif/tools/activate_idf_v5.5.3.sh"

alias dq='noglob dq'

alias cm=chezmoi
_jcl_collapsed_wd() {
  local i pwd
  pwd=("${(s:/:)PWD/#$HOME/~}")
  if (( $#pwd > 1 )); then
    for i in {1..$(($#pwd-1))}; do
      if [[ "$pwd[$i]" = .* ]]; then
        pwd[$i]="${${pwd[$i]}[1,2]}"
      else
        pwd[$i]="${${pwd[$i]}[1]}"
      fi
    done
  fi
  echo "${(j:/:)pwd}"
}

_jcl_venv() {
  [[ -n $VIRTUAL_ENV ]] && echo "%{$fg[yellow]%}(${VIRTUAL_ENV:t})%{$reset_color%} "
}

# user@hostname
if [[ $USER == littlej ]]; then
  PROMPT=''
else
  PROMPT='%{$fg[green]%}%n@'
fi
# lock icon and red hostname when running inside sandbox-exec
_jcl_sandboxed=$(python3 -c "import ctypes,os;print(ctypes.CDLL('/usr/lib/libsandbox.1.dylib').sandbox_check(os.getpid(),None,0))" 2>/dev/null)
if [[ $_jcl_sandboxed == 1 ]]; then
  PROMPT+='🔒%{$fg[red]%}%m%{$reset_color%}'
else
  PROMPT+='%{$fg[magenta]%}%m%{$reset_color%}'
fi
# abbreviate path
PROMPT+=':%{$fg[cyan]%}$(_jcl_collapsed_wd)%{$reset_color%} '
# python venv
PROMPT+='$(_jcl_venv)'
# git status
PROMPT+='$(git_prompt_info) '
# color the prompt from the last exit code
PROMPT+='%(?:%{$fg_bold[green]%}%1{➜%}:%{$fg_bold[red]%}%1{➜%}) '

RPROMPT=''

ZSH_THEME_GIT_PROMPT_PREFIX="[%{$FG[093]%}%U"
ZSH_THEME_GIT_PROMPT_SUFFIX="%{$reset_color%}]%u"
ZSH_THEME_GIT_PROMPT_DIRTY="%{$fg[red]%}✗"
ZSH_THEME_GIT_PROMPT_CLEAN="%{$fg[green]%}√"

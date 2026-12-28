
function build-pi-sandbox
{
  container build -t pi-sandbox ~/.zsh-custom/jail
}

function pi1
{
  container run --rm -it \
    -v "$PWD":/work \
    -v "$HOME/.pi":/home/agent/.pi \
    -e ANTHROPIC_API_KEY \
    pi-sandbox  "$@"
}

function ppi
{
  . ~/.env
  sandbox-exec -f ~/.zsh-custom/jail/pi.sb -D WORK="$PWD" -D HOME="$HOME" pi $@
}

function jail
{
  sandbox-exec -f ~/.zsh-custom/jail/pi.sb -D WORK="$PWD" -D HOME="$HOME" zsh
}

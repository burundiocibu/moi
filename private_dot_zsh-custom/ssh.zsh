export RSYNC_RSH="ssh -q"

# see ~/.notes.md
# The agent is started at login by ~/Library/LaunchAgents/local.ykagent.plist,
# and ~/.ssh/config points IdentityAgent at it. This is for ssh-add & friends.
export SSH_AUTH_SOCK=~/.ssh/ykagent.sock

#ssh-add -s /usr/local/lib/libykcs11.dylib
alias ssh-add-yk='ssh-add -s $(readlink -f /opt/homebrew/lib/libykcs11.dylib)'
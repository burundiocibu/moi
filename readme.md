# Home notes

# notes on my home dir repo
This is my home dir. There are many others that are like it. This one is mine.

## Initializing the bare repo
```zsh
alias gh='git --git-dir=$HOME/.home --work-tree=$HOME'
gh init --bare
gh config --local status.showUntrackedFiles no
gh add ...
gh commit 
gh remote add origin git@github.com:burundiocibu/home.git
# gh remote add origin git@sgl-git.arlut.utexas.edu:littlej/home.git
gh push
```
## Initializing a new machine
```zsh
sudo apt install zsh git
sudo usermod -s /usr/bin/zsh littlej
sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"
git clone --bare git@github.com:burundiocibu/home.git "$HOME/.home"
alias gh='git --git-dir=$HOME/.home --work-tree=$HOME'
gh config --local status.showUntrackedFiles no
gh checkout
```

## Using yubey cert for ssh auth

```bash
brew install openssh ykman yubico-piv-tool


ykman piv info
PIV version:              4.3.7
PIN tries remaining:      12
Management key algorithm: TDES
PUK is blocked
Management key is stored on the YubiKey, protected by PIN.
CHUID: <chuid>
CCC:   No data available
Slot 9A (AUTHENTICATION):
  Private key type: EMPTY
  Public key type:  RSA2048
  Subject DN:       CN=littlej,CN=Users,DC=arlut,DC=utexas,DC=edu
  Issuer DN:        CN=ARLCA-CA,DC=arlut,DC=utexas,DC=edu
  Serial:           <serial>
  Fingerprint:      <fingerprint>
  Not before:       2026-06-16T12:48:11+00:00
  Not after:        2028-06-15T12:48:11+00:00

cd ~/.ssh
ykman piv keys generate --algorithm ECCP256 \
  --pin-policy never --touch-policy always \
  82 /tmp/inside-pub.pem
ykman piv certificates generate \
    --subject "CN=littlej-inside" 82 /tmp/inside-pub.pem
ssh-keygen -D /opt/homebrew/lib/libykcs11.dylib
ssh-keygen -D /opt/homebrew/lib/libykcs11.dylib | grep ecdsa-sha2-nistp256 \
    > ~/.ssh/id_piv82.pub

Add the ecdsa-sha2-nistp256 to the remote authorized-keys

ssh-agent -P $(readlink -f /opt/homebrew/lib/libykcs11.dylib) -a ~/.ssh/ykagent.sock
SSH_AUTH_SOCK=~/.ssh/ykagent.sock ssh-add -s /opt/homebrew/lib/libykcs11.dylib
# type yubikey pin after the above
```

ssh config:
```
Host clau* nogle nokkel graffa arall oscar sgl* ai-*
    User littlej
    ProxyJump arl
    IdentityAgent ~/.ssh/ykagent.sock
    IdentitiesOnly yes
```


## Using personal yubikey to unlock machine.

brew install ykman
ykman piv access change-pin        # default 123456
ykman piv access change-puk        # default 12345678
ykman piv access change-management-key --generate --protect

# 9a = PIV auth, 9d = key management; macOS wants both
# use mgmt key in 1password
ykman piv keys generate 9a --algorithm ECCP256 /tmp/9a.pub
ykman piv keys generate 9d --algorithm ECCP256 /tmp/9d.pub
ykman piv certificates generate 9a --subject "CN=yk-login" /tmp/9a.pub
ykman piv certificates generate 9d --subject "CN=yk-keymgmt" /tmp/9d.pub

Reinsert the key and macOS should pop a pairing notification. If it doesn't:

sc_auth pairing_ui -s enable
sc_auth pairing_ui -f
# or do it by hand:
sc_auth identities                       # grab the hash
sudo sc_auth pair -h <HASH> -u $(whoami)
sc_auth list $(whoami)                   # verify

## Using 1password to store ssh keys

Yeah. I do. 

## Sandboxing the clankers on OSX
Turns out bwrap is very linux specific. 
~/.zsh-custom/ppi.zsh has two approaches; running a full container and using the OSX sandboxing
facility which seems akin to linux cgroups.

container build -t pi-sandbox .
container run --rm -it \
  -v "$PWD":/work \
  -v "$HOME/.pi":/home/agent/.pi \
  -e ANTHROPIC_API_KEY \
  pi-sandbox $@

vs

sandbox-exec -f ~/.zsh-custom/jail/pi.sb -D WORK="$PWD" -D HOME="$HOME" zsh $@

I'm going with the latter for now.
 
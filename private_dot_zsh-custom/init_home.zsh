function init_home
{
    ssh-keygen -R ${1}
    ssh-keyscan -q ${1} >>~/.ssh/known_hosts
    ssh-copy-id -i ~/.ssh/littlej4_rsa.pub ${1}
    rsync ~/.ssh/id_github_rsa ~/.ssh/id_github_rsa.pub ${1}:.ssh/
    ssh ${1} << 'EOF'
chmod 600 ~/.ssh/config ~/.ssh/id_github_rsa
ssh-keyscan -q github.com >> ~/.ssh/known_hosts
[ -d ~/.oh-my-zsh ] || sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)" "" --unattended
git clone --bare git@github.com:burundiocibu/home.git ~/.home
git --git-dir=$HOME/.home/ --work-tree=$HOME checkout -f
git --git-dir=$HOME/.home/ --work-tree=$HOME config --local status.showUntrackedFiles no
chmod go-rwx ~/.zsh-custom
sudo usermod -s /usr/bin/zsh littlej
EOF
}

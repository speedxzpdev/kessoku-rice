#!/bin/bash

# instalação de pacotes

echo "instalando pacotes..."

sudo pacman -S stow
sudo pacman -S fastfetch
sudo pacman -S kitty
sudo pacman -S picom
sudo pacman -S curl
sudo pacman -S zsh

echo "definindo zsh como padrão"
chsh -s /bin/zsh

echo "instalando oh my zsh"
sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"

echo "configuracao do zsh"
git clone --depth=1 https://github.com/romkatv/powerlevel10k.git ~/.oh-my-zsh/custom/themes/powerlevel10k

git clone https://github.com/zsh-users/zsh-autosuggestions \
~/.oh-my-zsh/custom/plugins/zsh-autosuggestions

source ~/.zshrc

# anti cinflito

echo "evitando conlito entre pastas..."

rm -rf ~/.config/fastfetch
rm -rf ~/.config/picom
rm -rf ~/.config/kitty

# simlinks
echo "aplicando alterações..."

stow config

# fim

fastfetch

echo "Welcome kessoku-rice"


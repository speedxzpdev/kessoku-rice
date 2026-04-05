#!/bin/bash

# instalação de pacotes

echo "instalando pacotes..."

sudo pacman -S stow
sudo pacman -S fastfetch
sudo pacman -S kitty
sudo pacman -S picom

# anti cinflito

echo "evitando conlito entre pastas..."

rm -rf ~/.config/fastfetch
rm -rf ~/.config/picom
rm -rf ~/.config/kitty

# simlinks
echo "aplicando alterações..."

stow config

# fim
echo "Welcome kessoku-rice"

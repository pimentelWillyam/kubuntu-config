#!/usr/bin/env bash

set -e

echo "==> Atualizando sistema"
sudo apt update

echo "==> Instalando pacotes base"
sudo apt install -y
git curl wget unzip build-essential
zsh eza bat fastfetch

echo "==> Instalando Oh My Zsh"
if [ ! -d "$HOME/.oh-my-zsh" ]; then
sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"
fi

echo "==> Instalando plugins do Zsh"
ZSH_CUSTOM=${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}

if [ ! -d "$ZSH_CUSTOM/plugins/zsh-autosuggestions" ]; then
git clone https://github.com/zsh-users/zsh-autosuggestions $ZSH_CUSTOM/plugins/zsh-autosuggestions
fi

if [ ! -d "$ZSH_CUSTOM/plugins/zsh-syntax-highlighting" ]; then
git clone https://github.com/zsh-users/zsh-syntax-highlighting $ZSH_CUSTOM/plugins/zsh-syntax-highlighting
fi

echo "==> Instalando Oh My Posh"
if ! command -v oh-my-posh >/dev/null 2>&1; then
curl -s https://ohmyposh.dev/install.sh | bash -s
fi

echo "==> Configurando tema do Oh My Posh"
mkdir -p "$HOME/.poshthemes"

if [ ! -f "$HOME/.poshthemes/dracula.omp.json" ]; then
echo "Coloque seu tema dracula.omp.json em ~/.poshthemes/"
fi

echo "==> Instalando Mise"
if ! command -v mise >/dev/null 2>&1; then
curl https://mise.run | sh
fi

echo "==> Criando estrutura Android SDK"
mkdir -p "$HOME/Android/Sdk"

echo "==> Criando script de monitores (SDDM)"
sudo mkdir -p /usr/local/bin

sudo tee /usr/local/bin/monitors.sh > /dev/null << 'EOF'
#!/bin/bash
xrandr --output DP-1 --primary --auto --pos 0x0
xrandr --output HDMI-A-1 --auto --rotate left --pos 1920x0
xrandr --output DP-2 --auto --pos 3000x0
EOF

sudo chmod +x /usr/local/bin/monitors.sh

echo "==> Configurando SDDM"
sudo mkdir -p /etc

if ! grep -q "DisplayCommand" /etc/sddm.conf 2>/dev/null; then
echo -e "[X11]\nDisplayCommand=/usr/local/bin/monitors.sh" | sudo tee /etc/sddm.conf
fi

echo "==> Definindo Zsh como padrão"
chsh -s $(which zsh)

echo "==> Setup concluído"
echo "Reinicie o sistema para aplicar tudo"

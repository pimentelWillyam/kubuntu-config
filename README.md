## Como usar

chmod +x setup.sh
./setup.sh
adicionar nerd fonts
adicionar tema
adicionar zshrc



## 💻 Sistema

* Distro: Kubuntu
* Desktop: KDE Plasma
* Shell: Zsh
* Display Manager: SDDM
* Theme: Dracula

---

## 📦 Pacotes base

```bash
sudo apt update && sudo apt install -y \
  git curl wget unzip build-essential \
  zsh eza bat fastfetch
```

---

## 🐚 Zsh + Oh My Zsh

### Instalar Zsh

```bash
sudo apt install zsh
chsh -s $(which zsh)
```

### Instalar Oh My Zsh

```bash
sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"
```

---

## 🔌 Plugins Zsh

```bash
git clone https://github.com/zsh-users/zsh-autosuggestions ${ZSH_CUSTOM:-~/.oh-my-zsh/custom}/plugins/zsh-autosuggestions

git clone https://github.com/zsh-users/zsh-syntax-highlighting ${ZSH_CUSTOM:-~/.oh-my-zsh/custom}/plugins/zsh-syntax-highlighting
```

---

## 🎨 Prompt (Oh My Posh)

### Instalar

```bash
curl -s https://ohmyposh.dev/install.sh | bash -s
```

### Tema

```bash
mkdir -p ~/.poshthemes
```

Coloque seu tema:

```
~/.poshthemes/dracula.omp.json
```

---

## 🧰 Mise (Node, Python, Java,  etc.)

```bash
curl https://mise.run | sh
```

Adicionar no shell:

```bash
echo 'eval "$(mise activate zsh)"' >> ~/.zshrc
```

---

## 🤖 Android SDK

### Estrutura esperada

```
~/Android/Sdk
```

### Variáveis (já no .zshrc)

* ANDROID_HOME
* platform-tools
* emulator
* cmdline-tools

## ⚙️ .zshrc

```bash
export ZSH="$HOME/.oh-my-zsh"

export ANDROID_HOME="$HOME/Android/Sdk"

export PATH="$HOME/.local/bin:$ANDROID_HOME/cmdline-tools/latest/bin:$ANDROID_HOME/platform-tools:$ANDROID_HOME/emulator:$PATH"

setopt no_nomatch
setopt histignorealldups sharehistory

ZSH_THEME=""

plugins=(
git
npm
zsh-autosuggestions
zsh-syntax-highlighting
)

source $ZSH/oh-my-zsh.sh

eval "$(mise activate zsh)"

if command -v oh-my-posh >/dev/null 2>&1; then
  eval "$(oh-my-posh init zsh --config ~/.poshthemes/dracula.omp.json)"
fi

bindkey -e

HISTSIZE=1000
SAVEHIST=1000
HISTFILE=~/.zsh_history

zstyle ':completion:*' auto-description 'specify: %d'
zstyle ':completion:*' completer _expand _complete _correct *approximate
zstyle ':completion:*' format 'Completing %d'
zstyle ':completion:*' group-name ''
zstyle ':completion:*' menu select=2
eval "$(dircolors -b)"
zstyle ':completion:*:default' list-colors ${(s.:.)LS_COLORS}
zstyle ':completion:*' list-colors ''
zstyle ':completion:*' list-prompt '%SAt %p: Hit TAB for more, or the character to insert%s'
zstyle ':completion:*' matcher-list '' 'm:{a-z}={A-Z}' 'm:{a-zA-Z}={A-Za-z}' 'r:|[.*-]=* r:|=* l:|=*'
zstyle ':completion:*' menu select=long
zstyle ':completion:*' select-prompt '%SScrolling active: current selection at %p%s'
zstyle ':completion:*' use-compctl false
zstyle ':completion:*' verbose true

zstyle ':completion:*:*:kill:*:processes' list-colors '=(#b) #([0-9]#)*=0=01;31'
zstyle ':completion:*:kill:*' command 'ps -u $USER -o pid,%cpu,tty,cputime,cmd'

alias ls="eza --icons"
alias ll="eza -lh --icons"
alias la="eza -lha --icons"

alias cat="bat"

alias ..="cd .."
alias ...="cd ../.."

alias gs="git status"
alias ga="git add"
alias gc="git commit -m"
alias gp="git push"
alias gl="git pull"

[[ -o interactive ]] && fastfetch
```


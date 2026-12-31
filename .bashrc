#
# ~/.bashrc
#

# If not running interactively, don't do anything

export QT_QPA_PLATFORMTHEME=qt5ct
export QT_STYLE_OVERRIDE=kvantum

export SUDO_EDITOR="nvim"

[[ $- != *i* ]] && return

# PS1='[\u@\h \W]\$ '

PS1='┌\[\e[37m\]\[\e[0m\]\[\e[34;47m\] \u \[\e[0m\]\[\e[37;44m\]\e[37;44m\] 󰋞 \w\[\e[0m\]\[\e[34m\]\[\e[37m\] \[\e[0m\]\n└󰁔 '

if [[ $((RANDOM % 30)) -eq 0 ]]; then
  pokemon-colorscripts -r -s --no-title
else
  pokemon-colorscripts -r --no-title
fi

# Aliases
alias ls='exa -lh --icons --color=always'
alias grep='grep --color=auto'
alias ipconfig='ip addr show'
alias reboot-windows='sudo efibootmgr --bootnext 0000 && reboot'
alias execute-scripts='~/.config/scripts/system/execute-scripts.sh'
alias neofetch='fastfetch'
alias chromium-nogpu='chromium --disable-gpu'
alias notepad='mousepad'
alias paint='pinta'
alias tty-clock='tty-clock -s -c'
alias visudo='EDITOR=nano visudo'
alias run-android='export PATH="$PATH:$HOME/Android/Sdk/emulator:$HOME/Android/Sdk/platform-tools" && emulator -avd Pixel_6'

add() {
  sudo pacman -S "$@" --noconfirm
}

remove() {
  sudo pacman -Rns "$@"
}

update() {
  sudo pacman -Syu --noconfirm
}

addy() {
  yay -S "$@" --noconfirm
}

removey() {
  yay -Rns "$@"
}

updatey() {
  yay -Syu --noconfirm
}

yt-dlp() {
  command yt-dlp -P ~/Videos "$@"
}

nvim() {
  cd "$@" && command nvim "$@"
}

source /usr/share/nvm/init-nvm.sh

# For Android Development
export ANDROID_HOME=$HOME/Android/Sdk
export PATH=$PATH:$ANDROID_HOME/tools:$ANDROID_HOME/platform-tools

set -g fish_greeting
set -gx EDITOR nano

if type -q kitty
    set -gx TERM xterm-kitty
end

if type -q eza
    alias ls='eza --icons=always --color=always --group-directories-first'
    alias ll='eza -al --icons=always --color=always --group-directories-first'
    alias tree='eza --tree --icons=always'
else
    alias ls='ls --color=auto'
    alias ll='ls -la --color=auto'
end

if type -q bat
    alias cat='bat --style=plain --paging=never'
end

alias upd='sudo pacman -Syu'
alias ins='sudo pacman -S'
alias rem='sudo pacman -Rns'
alias cleanup='sudo pacman -Rns (pacman -Qtdq)'

alias aur='yay -S'
alias aur-upd='yay -Syu --aur'

abbr -a mirrors 'sudo rate-mirrors --save=/etc/pacman.d/mirrorlist --allow-root arch'

if type -q zoxide
    zoxide init fish | source
    alias cd='z'
end

if type -q starship
    starship init fish | source
end

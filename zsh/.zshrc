#Path
export PATH="$HOME/.local/bin:$PATH"

# Aliases
alias l='lsd -l'
alias lt='lsd --tree'
alias lla='lsd -lAr'
alias nv='nvim'
alias cl='clear && lsd -l'
alias cd='z'
alias inv='nvim $(fzf -m --preview="bat --color=always {}")'

# Source
source /usr/share/zsh/plugins/zsh-vi-mode/zsh-vi-mode.plugin.zsh
source <(fzf --zsh)

if [[ "${widgets[zle-keymap-select]#user:}" != "starship_zle-keymap-select-wrapped" ]]; then
    eval "$(starship init zsh)"
fi

eval "$(zoxide init zsh)"

. "$HOME/.atuin/bin/env"

eval "$(atuin init zsh)"

autoload -U compinit; compinit
source ~/Tools/fzf-tab/fzf-tab.plugin.zsh

source /usr/share/zsh/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh

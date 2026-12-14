source /usr/share/cachyos-fish-config/cachyos-config.fish

function fish_greeting
end
export PATH="$HOME/.local/bin:$PATH"

# atuin shell history (config: ~/dotfiles/atuin)
if status is-interactive; and command -q atuin
    atuin init fish | source
end

# aliases
alias l 'ls -al'
alias vim 'nvim'
alias lg 'lazygit'
alias cd 'z'
alias meteo "curl v2.wttr.in/Brest\?1F"
alias j "just"

# ctrl+y accepts the autosuggestion (overrides fish's default yank binding)
bind ctrl-y accept-autosuggestion
bind -M insert ctrl-y accept-autosuggestion

# ctrl+f yanks (pastes from the kill buffer) instead of moving forward a char
bind ctrl-f yank
bind -M insert ctrl-f yank

# setup zoxide
zoxide init fish | source

# setup starship
starship init fish | source

set -U pure_color_mute 999999

# pnpm
set -gx PNPM_HOME '/home/thomasung/.local/share/pnpm'
if test "$PATH[1]" != "$PNPM_HOME/bin"
  set -gx PATH "$PNPM_HOME/bin" $PATH
end
# pnpm end

# Hermes Agent command
fish_add_path "$HOME/.local/bin"

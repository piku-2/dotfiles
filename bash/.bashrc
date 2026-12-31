# ============================================================================
# Bash interactive shell configuration (Omarchy 4 / Quattro)
# ============================================================================
# Managed by: ~/dotfiles (GNU Stow package: bash)
# Policy:
#   - Keep bash as the login/interactive shell (do NOT migrate to zsh).
#   - Do NOT edit /usr/share/omarchy/default/bash/rc; override below instead.
#   - nvim and tmux configs live in ~/config/ (separate repo), NOT ~/dotfiles.
# ============================================================================

# Omarchy environment (OMARCHY_PATH + PATH), needed even for non-interactive shells
[[ -r /usr/share/omarchy/default/bash/env-bootstrap ]] && source /usr/share/omarchy/default/bash/env-bootstrap

# If not running interactively, don't do anything else (leave this above the rc source)
[[ $- != *i* ]] && return

# All the default Omarchy aliases and functions
# (don't mess with these directly, just overwrite them here!)
source "$OMARCHY_PATH/default/bash/rc"

# Add your own exports, aliases, and functions here.
#
# Make an alias for invoking commands you use constantly
# alias p='python'

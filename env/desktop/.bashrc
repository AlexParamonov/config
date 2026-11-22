# If not running interactively, don't do anything
[ -z "$PS1" ] && return

BASH_USER_CONFIGS=~/.bash

source $BASH_USER_CONFIGS/env/base.sh
source $BASH_USER_CONFIGS/color_table.sh
source $BASH_USER_CONFIGS/color_setup.sh
# source $BASH_USER_CONFIGS/rbenv.sh
source $BASH_USER_CONFIGS/config.sh
source $BASH_USER_CONFIGS/ruby_tweaks.sh
source $BASH_USER_CONFIGS/prompt.sh
source $BASH_USER_CONFIGS/aliases.sh
source $BASH_USER_CONFIGS/completion.sh
# source $BASH_USER_CONFIGS/vault.sh
# source $BASH_USER_CONFIGS/rvm.sh
source $BASH_USER_CONFIGS/asdf.sh
source $BASH_USER_CONFIGS/elixir.sh
source $BASH_USER_CONFIGS/rust.sh
source $BASH_USER_CONFIGS/eb.sh
source $BASH_USER_CONFIGS/python.sh
source $BASH_USER_CONFIGS/yarn.sh
source $BASH_USER_CONFIGS/fzf.sh
source $BASH_USER_CONFIGS/github.sh
source $BASH_USER_CONFIGS/ai.sh

### Added by the Heroku Toolbelt
export PATH="/usr/local/heroku/bin:$PATH"
export PATH="$HOME/.local/bin:$PATH"

# source ~/.nvm/nvm.sh
source ~/.vim/plugged/gruvbox/gruvbox_256palette.sh
# export NVM_DIR="/home/ap/.nvm"
# [ -s "$NVM_DIR/nvm.sh" ] && . "$NVM_DIR/nvm.sh"  # This loads nvm

source $BASH_USER_CONFIGS/env/desktop.sh

command -v direnv >/dev/null && eval "$(direnv hook bash)"

# Add local bin directory to PATH (after all other PATH modifications)
export PATH="./bin:$PATH"
export ROCM_PATH=/opt/rocm
export PATH=$PATH:/opt/rocm/bin

alias bat=batcat

# Use the GNOME keyring agent; a fresh ssh-agent per shell hides the loaded key.
if [ -S "/run/user/$(id -u)/keyring/ssh" ]; then
  export SSH_AUTH_SOCK="/run/user/$(id -u)/keyring/ssh"
fi

clear

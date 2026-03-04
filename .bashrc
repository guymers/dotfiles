# ~/.bashrc

TERM=xterm-color

# If not running interactively, don't do anything
[[ $- != *i* ]] && return

source "$HOME/.bash_aliases"

PS1='[\u@\h:\W]\$ '

# Set a fancy prompt (non-color, unless we know we "want" color)
case "$TERM" in
  xterm-color) color_prompt=yes;;
esac

if [ "$color_prompt" = yes ]; then
  PS1='\[\033[01;32m\]\u@\h\[\033[00m\]:\[\033[01;34m\]\W\[\033[00m\]\$ '
fi
unset color_prompt

# window title
PS1="\[\e]2;\u@\H:\w\a\]$PS1"

# Make sure terminal resizing is noticed
shopt -s checkwinsize

export EDITOR=vim

# Append to the history file, don't overwrite it
shopt -s histappend

# Save multi-line commands as one command
shopt -s cmdhist

# Record each line as it gets issued
PROMPT_COMMAND='history -a'

export HISTSIZE=50000
export HISTFILESIZE=$HISTSIZE
export HISTCONTROL=ignorespace:ignoredups:erasedups
export HISTTIMEFORMAT='%F %T | '

# iso ls timestamps
export TIME_STYLE=long-iso

export XDG_CONFIG_HOME="$HOME/.config"
export XDG_CACHE_HOME="$HOME/.cache"
export XDG_DATA_HOME="$HOME/.local/share"
export XDG_STATE_HOME="$HOME/.local/state"

export CARGO_HOME="$XDG_CONFIG_HOME/cargo"
export GRADLE_USER_HOME="$XDG_CONFIG_HOME/gradle"
export GTK2_RC_FILES="$XDG_CONFIG_HOME/gtk-2.0/gtkrc"
export INPUTRC="$XDG_CONFIG_HOME/readline/inputrc"
export KUBECACHEDIR="$XDG_CACHE_HOME/kube"
export LESSHISTFILE="$XDG_STATE_HOME/less_history"
export HISTFILE="$XDG_STATE_HOME/bash_history"
export MPLAYER_HOME="$XDG_CONFIG_HOME/mplayer"
export CUDA_CACHE_PATH="$XDG_CACHE_HOME/nv"
export NPM_CONFIG_USERCONFIG="$XDG_CONFIG_HOME/npm/config"
export PACKER_CACHE_DIR="$XDG_CACHE_HOME/packer"
export PACKER_CONFIG_DIR="$XDG_STATE_HOME/packer"
export PASSWORD_STORE_DIR="$XDG_DATA_HOME/pass"
export PGPASSFILE="$XDG_CONFIG_HOME/postgresql/pgpass"
export PSQL_HISTORY="$XDG_STATE_HOME/postgresql/history"
export PSQLRC="$XDG_CONFIG_HOME/postgresql/psqlrc"
export PYTHONSTARTUP="$XDG_CONFIG_HOME/python/pythonrc"
export PYTHON_HISTORY="$XDG_STATE_HOME/python_history"
export RUSTUP_HOME="$XDG_DATA_HOME/rustup"
export VAGRANT_HOME="$XDG_CACHE_HOME/vagrant"

export XCURSOR_PATH="/usr/share/icons:$XDG_DATA_HOME/icons"

source "$HOME/.bash_custom"

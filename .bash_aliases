alias ls='ls --color=auto'

alias battery='acpi'
alias lock='loginctl lock-session'

alias mvn='mvn -gs "$XDG_CONFIG_HOME/maven2/settings.xml"'
alias nvidia-settings='/usr/bin/nvidia-settings --config="$XDG_CONFIG_HOME/nvidia/settings"'

alias pacup='sudo pacman -Syu'
alias pacremove='sudo pacman -Rnus'
alias pacunused='pacman -Qdt'
alias pacclean='sudo pacman -Scc'

# ~/.bashrc: interactive shell configuration

export BROWSER=librewolf
export EDITOR=nvim

export PATH="$HOME/.local/bin:$PATH"
export PATH="$HOME/.opencode/bin:$PATH"
export PATH="$PATH:."

alias ls='ls -hF --color=auto'
alias ll='ls -lhF --color=auto'
alias la='ls -AhF --color=auto'

PS1="\n\w > "

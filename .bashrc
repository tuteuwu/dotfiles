#
# ~/.bashrc
#

# If not running interactively, don't do anything
[[ $- != *i* ]] && return

alias ls='ls --color=auto'
alias grep='grep --color=auto'
alias config='/usr/bin/git --git-dir=/home/tute/.cfg/ --work-tree=/home/tute'
alias emacs='emacs -nw'

PS1='[\W]\$ '

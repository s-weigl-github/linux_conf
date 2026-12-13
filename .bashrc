# ~/.bashrc: executed by bash(1) for non-login shells.
#
# Note: PS1 and umask are already set in /etc/profile. You should not
# need this unless you want different defaults for root.
 PS1='[\[\e[35m\]\D{%H:%M:%S %a %d %b}\[\e[0m\] \[\e[31m\]\u\[\e[0m\]@\[\e[36m\]\h\[\e[0m\]]:\n \[\e[1;33m\]\w\[\e[0m\] \[\e[90m\]\\$\[\e[0m\] '
## PS1="[\[\e[35m\]\d\[\e[m\] \[\e[36m\]\A\[\e[m\] \[\e[33m\]\w\[\e[m\]]\[\e[32m\]\\$\[\e[m\] "
## PS1='\[\e[0;93m\]<\[\e[0;95m\]\t \[\e[0;37m\]\d\[\e[0;93m\]>\[\e[0;96m\]\u\[\e[0;96m\]@\[\e[0;96m\]\h\[\e[0m\]:\[\e[0;92m\]\w\[\e[0;38;5;39m\]\$ \[\e[0m\]'
## PS1='\[\e[38;2;45;212;191m\]\[\[\e[0m\]\[\e[38;2;45;212;191m\]\d\[\e[0m\]\[\e[38;2;45;212;191m\]\space\[\e[0m\]\[\e[38;2;45;212;191m\]\A\[\e[0m\]\[\e[38;2;45;212;191m\]\space\[\e[0m\]\[\e[38;2;45;212;191m\]\PWD\[\e[0m\]\[\e[38;2;45;212;191m\]\]\[\e[0m\]\[\e[38;2;45;212;191m\]\space\[\e[0m\]\[\e[38;2;45;212;191m\]\newline\[\e[0m\]\[\e[38;2;45;212;191m\]\prompt\[\e[0m\]\[\e[38;2;45;212;191m\]\space\[\e[0m\]'
##PS1='\[\033[1;33m\]╭╴\[\033[1;35m\]\[\e[3m\]\D{%H:%M:%S %a %d %b} \[\e[m\]\[\e[m\]\[\e[1m\]${debian_chroot:+($debian_chroot)}\[\e[m\]\[\e[3m\]\u\[\e[m\]\[\033[1;36m\]\[\e[3m\]＠\[\e[m\]\[\e[3m\]\h\[\e[m\]\[\033[0;36m\]\[\033[0;93m\[\e[m\]\n\[\033[1;33m\]╰\[\033[0;32m\]⌊\[\e[3m\]\[\033[1;36m\]\w\[\e[m\]\[\e[m\]\[\033[0;32m\]⌋\[\033[00m\]\[\033[0;31m\]→ \[\e[m\]\[\033[0;37m\]'
 umask 022
#
#export LANG=de_DE.UTF-8
export EDITOR=nano
#
export HISTSIZE='5000'
export HISTFILESIZE='5000'
export HISTCONTROL=ignoredups:ereasedups:ignorespace
#
# You may uncomment the following lines if you want `ls' to be colorized:
 export LS_OPTIONS='--color=auto'
 eval "$(dircolors)"
 alias ls='ls $LS_OPTIONS -F'
 alias ll='ls $LS_OPTIONS -l'
 alias l='ls $LS_OPTIONS -lA'
#
# grep color config
export GREP_OPTIONS='--color=always'
alias grep='grep -ni --color=auto'
# Some more alias to avoid making mistakes:
 alias rm='rm -i'
 alias cp='cp -i'
 alias mv='mv -i'
alias cl='clear'
alias inxi='inxi --admin --verbosity=7 --filter --no-host --width -w berlin,germany'
alias btop='btop --force-utf'
alias bcat='batcat' # batcat is a alternate to the cat command
alias diff='diff -y --color=auto' # display diff in 2 colums with color
alias tree='tree -aCL 3' # tree 3 level with color and hidden files
#
alias ssha='eval $(ssh-agent && ssh-add ~/.ssh/ansible)'
#
alias make='make -j$(nproc --ignore=1)'
# path to script
export PATH=$HOME/scripts:$PATH
export PAGER='most'
#
# Less Colors for Man Pages
export LESS_TERMCAP_mb=$'\E[01;31m'       # begin blinking
export LESS_TERMCAP_md=$'\E[01;38;5;74m'  # begin bold
export LESS_TERMCAP_me=$'\E[0m'           # end mode
export LESS_TERMCAP_se=$'\E[0m'           # end standout-mode
export LESS_TERMCAP_so=$'\E[38;5;246m'    # begin standout-mode - info box
export LESS_TERMCAP_ue=$'\E[0m'           # end underline
export LESS_TERMCAP_us=$'\E[04;38;5;146m' # begin underline

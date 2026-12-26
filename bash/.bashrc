#
# ~/.bashrc
#

# If not running interactively, don't do anything
[[ $- != *i* ]] && return

supercd() {
    dir=$(fzf --walker=dir,hidden --walker-root="$HOME" --style=full --height=20 --layout=reverse)
    echo $dir
}

projectcd() {
    dir=$(fzf --walker=dir,hidden --walker-root="$PWD" --style=full --height=20 --layout=reverse)
    echo $dir
}

alias cls='colorls'
alias ls='ls --color=auto'
alias init-vksdk='source ~/scripts/init-vksdk.sh'
alias ll='ls -hAl'
alias grep='grep --color=auto'
alias fetch='fastfetch'
alias cl='clear'
alias cpp='~/scripts/./cpp.bash'
alias bin='~/scripts/./bin.bash'
alias gdc='git add . && git commit -m "." && git push'
alias pd='cd $(projectcd)'
alias scd='cd $(supercd)'
alias e='nvim $(fzf --walker=file,hidden --walker-root=$PWD --style=full --layout=reverse)'

# PS1='\[\e[01m\]\[\e[33m\]\u@\h\[\e[0m\]: \[\e[01m\]\[\e[35m\]\W\[\e[0m\] \[\e[0m\]$ '
# PS1='󰣇 \[\e[34m\]\w\[\e[0m\] \[\e[0m\]$ '

export PATH="$PATH:~/.cargo/bin"
export PATH="$HOME/.local/bin:$PATH"
export EDITOR=nvim
export BAT_PAGER="less -R --incsearch"
export LANG=en_US.UTF-8
export LC_CTYPE=en_US.UTF-8
export PATH="$HOME/.config/emacs/bin:$PATH"
export PATH=$HOME/bin:$HOME/.local/bin:/usr/local/bin:$PATH:$HOME/.local/share/gem/ruby/3.4.0/bin/:$PATH
export MANPAGER="nvim +Man!"
export HISTSIZE=50000
export HISTFILESIZE=100000

shopt -s histappend
# export VIMRUNTIME=~/workspace/neovim/runtime

# if [[ $- == *i* ]]; then
#   fastfetch
# fi

source /usr/share/nvm/init-nvm.sh
eval "$(starship init bash)"

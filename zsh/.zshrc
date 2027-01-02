# Enable Powerlevel10k instant prompt. Should stay close to the top of ~/.zshrc.
# Initialization code that may require console input (password prompts, [y/n]
# confirmations, etc.) must go above this block; everything else may go below.
if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi

export PATH=$HOME/bin:$HOME/.local/bin:$HOME/.local/share/gem/ruby/3.4.0/bin/:/usr/local/bin:$PATH
ZSH=/usr/share/oh-my-zsh/

supercd() {
    dir=$(fzf --walker=dir,hidden --walker-root="$HOME" --style=full --height=20 --layout=reverse)
    echo $dir
}

alias e='nvim $(fzf --walker=file,hidden --walker-root=$PWD --style=full --layout=reverse)'
alias fetch='fastfetch'
alias cl='clear'
alias init-vksdk='source ~/scripts/init-vksdk.sh'
alias cls='colorls'
alias cll='colorls -lAh'
alias dev='tmux new -As dev'
alias projects='tmux new -As projects'
alias gdc='git add . && git commit -m "." && git push'
alias cpp='~/scripts/./cpp.bash'
alias bin='~/scripts/./bin.bash'
alias scd='cd $(supercd)'

ZSH_THEME="robbyrussell"
# ZSH_THEME="kafeitu"
# ZSH_THEME="kphoen"
# ZSH_THEME="gianu"
# ZSH_THEME="powerlevel10k/powerlevel10k"

plugins=(git)

export LANG=en_US.UTF-8
export MANPAGER="nvim +Man!"

if [[ -n $SSH_CONNECTION ]]; then
  export EDITOR='vim'
else
  export EDITOR='nvim'
fi

[[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh

alias ls='ls --color=auto'
bindkey '^H' backward-kill-word

source /usr/share/zsh/plugins/zsh-autosuggestions/zsh-autosuggestions.zsh
source /usr/share/zsh/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh

ZSH_CACHE_DIR=$HOME/.cache/oh-my-zsh
if [[ ! -d $ZSH_CACHE_DIR ]]; then
  mkdir $ZSH_CACHE_DIR
fi

source $ZSH/oh-my-zsh.sh

# eval "$(starship init zsh)"
# eval "$(oh-my-posh init zsh --config emodipt-extend)"
# To customize prompt, run `p10k configure` or edit ~/dotfiles/zsh/.p10k.zsh.
[[ ! -f ~/dotfiles/zsh/.p10k.zsh ]] || source ~/dotfiles/zsh/.p10k.zsh

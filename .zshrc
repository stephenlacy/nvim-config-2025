# Enable Powerlevel10k instant prompt. Should stay close to the top of ~/.zshrc.
# Initialization code that may require console input (password prompts, [y/n]
# confirmations, etc.) must go above this block; everything else may go below.
if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi
# ignore instant prompt error message
typeset -g POWERLEVEL9K_INSTANT_PROMPT=quiet

export HOMEBREW_NO_ANALYTICS=1

# If you come from bash you might have to change your $PATH.
export PATH=$HOME/bin:/usr/local/bin:$PATH
export PATH="/opt/homebrew/bin:$PATH"
export PATH="/opt/homebrew/opt/openssl@3/bin:$PATH"
export PATH="/Users/sl/.cargo/bin:$PATH"

# Path to your oh-my-zsh installation.
export ZSH="/Users/sl/.oh-my-zsh"


export PNPM_HOME="/Users/sl/Library/pnpm"
case ":$PATH:" in
  *":$PNPM_HOME:"*) ;;
  *) export PATH="$PNPM_HOME:$PATH" ;;
esac

# Yubi key
# export GPG_TTY="$(tty)"
# export SSH_AUTH_SOCK=$(gpgconf --list-dirs agent-ssh-socket)
# gpgconf --launch gpg-agent

ZSH_THEME="powerlevel10k/powerlevel10k"

# Uncomment the following line to disable auto-setting terminal title.
DISABLE_AUTO_TITLE="true"

# Add wisely, as too many plugins slow down shell startup.
plugins=(
  git
  elixir_mix
)

source $ZSH/oh-my-zsh.sh

# [[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh

##### My settings

export EDITOR=nvim
export GOPATH=$HOME/Projects/Go
export PATH=$PATH:$GOROOT/bin:$GOPATH/bin
autoload -Uz compinit
compinit
zstyle ':completion:*' menu select

# aliases

alias v=nvim
alias zed="/Applications/Zed.app/Contents/MacOS/zed"
alias e=exit
alias f=fff # f***ing fast file manager
alias k=kubectl

# alias l='ls -aF'
alias ll='ls -aFl'
alias l='eza -l'
alias ...='cd ../../'

alias kn='killall node'

alias cat='bat' # brew install bat

alias g='git'
alias ga='git add'
alias gb='git branch'
alias gd='git diff'
alias gst='git status'
alias gcmsg='git commit -m'
alias gco='git checkout'
alias glo="git log --graph --pretty=format:'%C(bold yellow)%h%Creset -%C(cyan)%d%Creset %s %Cgreen(%cr) %C(bold blue)<%an>%Creset' --abbrev-commit"
alias gf='git fetch'
alias gl='git set-upstream > /dev/null 2>&1 && git pull'
alias gp='git push'
alias gpom='git push origin master'
alias grbm='git rebase master'
alias grb='git rebase -i'
alias gca='git commit --amend'
alias gm='git merge'
alias gc='gco -- .'
alias grsl='git reset --hard @{1}'
alias cp='cp -r'
alias tf='terraform'
alias p='pnpm'

# alias neovide='/Applications/neovide.app/Contents/MacOS/neovide --frame=none --maximized .'
alias docker-compose='docker compose'

go_cover () {
    t="/tmp/go-cover.$$.tmp"
    go test -coverprofile=$t $@ && go tool cover -html=$t && unlink $t
}

export FZF_DEFAULT_COMMAND="rg --files --ignore -q --hidden -g '!.git/,!game/'"

source <(kubectl completion zsh)

export PATH="/opt/homebrew/opt/ruby/bin:$PATH"

if [ -z "$TMUX" ]; then
  # exec tmux new-session # -A -s workspace
  exec tmux 
fi

# pnpm
export PNPM_HOME="/Users/sl/Library/pnpm"
case ":$PATH:" in
  *":$PNPM_HOME:"*) ;;
  *) export PATH="$PNPM_HOME:$PATH" ;;
esac
# pnpm end

unsetopt share_history
setopt no_share_history
setopt HIST_EXPIRE_DUPS_FIRST
setopt HIST_IGNORE_DUPS
setopt HIST_IGNORE_ALL_DUPS
export HISTSIZE=9000000
HISTSIZE=9000000

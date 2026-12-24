alias ll='eza -la --icons --git --group-directories-first --time-style=relative'
alias lt='eza --tree --icons --git --level=2'
alias gits='git status'

PROMPT='%F{blue}%1~%f | '

HISTSIZE=10000
SAVEHIST=10000
HISTFILE=~/.zsh_history
setopt SHARE_HISTORY
setopt HIST_IGNORE_ALL_DUPS

bindkey -e

reset_cursor() { echo -ne '\e[2 q' }
precmd_functions+=(reset_cursor)

export EDITOR="nvim"
export VISUAL="nvim"

export FZF_DEFAULT_COMMAND="fd --hidden --strip-cwd-prefix --exclude .git"
export FZF_CTRL_T_COMMAND="$FZF_DEFAULT_COMMAND"
export FZF_ALT_C_COMMAND="fd --type=d --hidden --strip-cwd-prefix --exclude .git"

export PATH="$HOME/.local/bin:$PATH"

[[ -f ~/.zshrc.local ]] && source ~/.zshrc.local

autoload -Uz compinit && compinit -i

(( $+commands[zoxide] )) && eval "$(zoxide init zsh)"
(( $+commands[fzf] )) && eval "$(fzf --zsh)"
[[ -r ~/.config/fzf-git.sh/fzf-git.sh ]] && source ~/.config/fzf-git.sh/fzf-git.sh

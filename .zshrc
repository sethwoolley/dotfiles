. "$HOME/.config/dotfiles/shell/common.sh"

HISTFILE="$HOME/.zsh_history"
HISTSIZE=2000
SAVEHIST=2000
setopt HIST_IGNORE_SPACE HIST_IGNORE_DUPS APPEND_HISTORY

alias resource='source ~/.zshrc'

autoload -Uz add-zsh-hook
dotfiles_prompt() {
    local branch
    psvar[1]=${DOTFILE_HOSTNAME:-$HOST}
    branch=$(command git branch --show-current 2>/dev/null)
    psvar[2]=${branch:+ ($branch)}
}
add-zsh-hook precmd dotfiles_prompt
PROMPT=$'\n''[ %F{228}%n%F{196}@%B%F{10}%1v%f%b %~%F{32}%2v%f ]'$'\n''%B%F{10}$%f%b '

if [[ -r ~/.fzf.zsh ]]; then
    source ~/.fzf.zsh
elif (( $+commands[fzf] )); then
    source <(fzf --zsh)
fi

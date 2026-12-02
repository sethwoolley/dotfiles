# Sourced by interactive Bash and zsh.
export EDITOR=vim

for _dotfiles_dir in "$HOME/bin" "$HOME/scripts" "$HOME/.fzf/bin"; do
    [ -d "$_dotfiles_dir" ] || continue
    case ":$PATH:" in
        *:"$_dotfiles_dir":*) ;;
        *) PATH="$_dotfiles_dir:$PATH" ;;
    esac
done
unset _dotfiles_dir
export PATH

alias grep='grep --color=auto'
case "$(uname -s)" in
    Darwin) alias ls='ls -G' ;;
    *) alias ls='ls --color=auto' ;;
esac
alias ll='ls -alF'
alias la='ls -A'
alias l='ls -CF'
alias diff='git diff --no-index'
alias imgcat='wezterm imgcat'
alias meq='squeue'
alias stonks='curl terminal-stocks.dev/ARM,AMD'

if command -v batcat >/dev/null 2>&1; then
    alias cat='batcat -pP'
    alias bless='batcat --paging=always'
elif command -v bat >/dev/null 2>&1; then
    alias cat='bat -pP'
    alias bless='bat --paging=always'
fi

stock() {
    if [ -z "${1:-}" ]; then
        echo "Usage: stock SYMBOL"
        return 1
    fi
    curl -s "terminal-stocks.dev/$1"
}

unalias fkill 2>/dev/null || :
fkill() {
    local pid
    pid=$(ps -ax -o pid=,command= | fzf | awk '{print $1}')
    [ -n "$pid" ] && kill "$pid"
}

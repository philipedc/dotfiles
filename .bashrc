export PATH="$PATH:$HOME/.local/bin"

# Modified commands
alias cp='cp -i'
alias mv='mv -i'
alias rm='rm -i'
alias mkdir='mkdir -p'
alias ps='ps -ef'
alias ping='ping -c 10'
alias less='less -R'
alias ls='ls -AF'
alias ll='ls -lF'

# cd aliases
alias ..='cd ..'
alias ...='cd ../..'
alias ....='cd ../../..'

# Usage: compress file1 folder1 file2 archive_name
# Compresses all items into archive_name.tar.gz
compress() {
    if [ "$#" -lt 2 ]; then
        printf 'Usage: compress file1 [file2 ...] archive_name\n' >&2
        return 1
    fi

    # Rotate positional parameters so the last arg moves to $1,
    # keeping spaces, newlines, and special characters intact.
    _n=$(($# - 1))
    _i=0
    while [ "$_i" -lt "$_n" ]; do
        set -- "$@" "$1"
        shift
        _i=$((_i + 1))
    done

    _archive=$1
    shift

    case "$_archive" in
        *.tar.gz) ;;
        *) _archive="${_archive}.tar.gz" ;;
    esac

    tar -czf "$_archive" -- "$@"
    _rc=$?
    unset _n _i _archive
    return "$_rc"
}
# Decompress
decompress() {
    tar -xzf "$1"
}

# cd function
cd() {
    if [ "$#" -gt 0 ]; then
        command cd "$@" 2>/dev/null && ls
    else
        command cd "$HOME" && ls
    fi
}

export EDITOR=vim VISUAL=vim

# Directories to ignore (space-separated; POSIX has no arrays)
IGNORE_DIRS='node_modules .git .venv __pycache__ .run .claude .ruff_cache'

# ripgrep uses parallelism, and can find files
_rg_excludes=
for _dir in $IGNORE_DIRS; do
    _rg_excludes="${_rg_excludes} --glob '!${_dir}'"
done
export FZF_DEFAULT_COMMAND="rg --files --hidden --follow${_rg_excludes}"

# grep with ignored directories
alias rg="rg${_grep_excludes}"

# FZF alias
ff() {
    _files=$(fzf -m --preview='cat {}') || return
    printf '%s\n' "$_files"
    _old_ifs=$IFS
    IFS='
'
    set -f
    set -- $_files
    set +f
    IFS=$_old_ifs
    unset _files _old_ifs
    [ "$#" -gt 0 ] && "${EDITOR:-vim}" -- "$@"
}

# History
export HISTSIZE=50000
git_branch() {
    _branch=$(git symbolic-ref --short HEAD 2>/dev/null || git rev-parse --short HEAD 2>/dev/null)
    if [ -n "$_branch" ]; then
        printf ' (%s)' "$_branch"
    fi
    unset _branch
}

# Terminal prompt
USER_NAME=$(id -un)
HOST_NAME=$(uname -n)

_color_user=$(printf '\033[38;5;32m')
_color_pwd=$(printf '\033[38;5;196m')
_color_git=$(printf '\033[38;5;35m')
_color_reset=$(printf '\033[0m')

PS1="${_color_user}${USER_NAME}${_color_reset}@${HOST_NAME} ${_color_pwd}\$PWD${_color_reset}${_color_git}\$(git_branch)${_color_reset} \$ "

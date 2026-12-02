(( $+commands[omi] )) || return

# Set up completions
_omi_completion_dir="${XDG_CACHE_HOME:-$HOME/.cache}/zsh/completions"
_omi_completion_file="$_omi_completion_dir/_omi"

mkdir -p "$_omi_completion_dir"
fpath=("$_omi_completion_dir" $fpath)

if [[ ! -f "$_omi_completion_file" ]]; then
  omi completion zsh >| "$_omi_completion_file"
fi

autoload -Uz _omi

unset _omi_completion_dir _omi_completion_file

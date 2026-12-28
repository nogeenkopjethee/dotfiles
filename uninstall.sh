#!/usr/bin/env bash

script_dir=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)

# Remove every exact occurrence of a line from a file, along with the blank
# line directly before it (as added by install.sh)
remove_line() {
  local line=$1 file=$2
  [[ -f $file ]] && grep -qxF "$line" "$file" || return 0
  local result
  result=$(awk -v line="$line" '
    $0 == line { held = 0; next }
    held { print ""; held = 0 }
    $0 == "" { held = 1; next }
    { print }
    END { if (held) print "" }
  ' "$file")
  # Write in place so a symlinked file stays a symlink
  printf '%s\n' "$result" > "$file"
}

remove_line "source ${script_dir/#$HOME\//\~/}/zsh/config.zsh" ~/.zshrc

ghostty_config="${XDG_CONFIG_HOME:-$HOME/.config}/ghostty/config.ghostty"
remove_line "config-file = $script_dir/ghostty/config.ghostty" "$ghostty_config"

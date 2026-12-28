#!/usr/bin/env bash

script_dir=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)

# Append a line to a file, unless the file already contains that exact line
append_once() {
  local line=$1 file=$2
  mkdir -p "$(dirname "$file")"
  if ! grep -qxF "$line" "$file" 2>/dev/null; then
    echo -e "\n$line" >> "$file"
  fi
}

append_once "source ${script_dir/#$HOME\//\~/}/zsh/config.zsh" ~/.zshrc

ghostty_config="${XDG_CONFIG_HOME:-$HOME/.config}/ghostty/config.ghostty"
append_once "config-file = $script_dir/ghostty/config.ghostty" "$ghostty_config"

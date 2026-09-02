#!/usr/bin/env bash

script_dir=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)
echo -e "\nsource ${script_dir/#$HOME\//~/}/zsh/config.zsh" >> ~/.zshrc
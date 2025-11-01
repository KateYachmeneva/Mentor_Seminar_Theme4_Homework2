#!/bin/bash
set -e

[ -z "$1" ] && echo "Использование: $0 <путь_к_директории>" && exit 1
new_dir="$1"

echo "Текущий PATH: $PATH"

case ":$PATH:" in *":$new_dir:"*) ;; *) export PATH="$PATH:$new_dir";; esac
echo "Новый PATH: $PATH"

shell_base="$(basename "$SHELL")"
if [ "$shell_base" = "zsh" ]; then
  config_file="$HOME/.zshrc"
else
  config_file="$HOME/.bashrc"
fi
[ -f "$config_file" ] || touch "$config_file"

line="export PATH=\"\$PATH:$new_dir\""
grep -qxF "$line" "$config_file" || echo "$line" >> "$config_file"

echo "Добавлено в $config_file"
echo "Чтобы применить изменения: source \"$config_file\""

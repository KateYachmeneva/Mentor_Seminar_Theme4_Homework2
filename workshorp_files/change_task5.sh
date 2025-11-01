for f in *; do [ -f "$f" ] && mv "$f" "$(echo "$f" | tr 'A-Z' 'a-z')"; done

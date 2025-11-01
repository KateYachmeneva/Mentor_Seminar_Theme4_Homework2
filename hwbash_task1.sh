#!/bin/bash

file="$1"

echo "=== Создаём список файлов с типами ==="
> file_list.txt
for item in *; do
  if [ -d "$item" ]; then
    echo "$item — каталог" >> file_list.txt
  elif [ -f "$item" ]; then
    echo "$item — файл" >> file_list.txt
  elif [ -L "$item" ]; then
    echo "$item — ссылка" >> file_list.txt
  else
    echo "$item — другое" >> file_list.txt
  fi
done

cat file_list.txt
echo
echo "=== Проверка наличия файла '$file' ==="
if grep -q "^$file —" file_list.txt; then
  echo "Файл '$file' найден в списке"
else
  echo "Файл '$file' отсутствует в списке"
fi

echo
echo "=== Права доступа ==="
while read line; do
  item=$(echo "$line" | cut -d' ' -f1)
  [ -e "$item" ] && echo "$item — права: $(stat -c %A "$item")"
done < file_list.txt

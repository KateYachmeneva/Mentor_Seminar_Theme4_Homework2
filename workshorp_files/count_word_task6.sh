#!/bin/bash
read -p "Введите имя файла: " filename
read -p "Введите слово для поиска: " word

if [ -f "$filename" ]; then
  count=$(grep -oi "$word" "$filename" | wc -l)
  echo "Слово '$word' встречается в файле '$filename' $count раз(а)."
else
  echo "Файл '$filename' не найден."
fi

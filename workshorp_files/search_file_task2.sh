
read -p "Введите путь к файлу" filename
if [ -f "$filename" ]; then
 echo "Файл '$filename' найден "
else 
 echo  "Файл '$filename'не найден "
fi

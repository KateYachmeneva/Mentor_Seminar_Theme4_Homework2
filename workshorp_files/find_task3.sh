read -p "Input directory name " dir

if [ -d"$dir" ]; then
  date_str=$(date +"%Y-%m-%d")
  archive_name="$(basename "$dir")_$date_str.tar.gz"

  tar -czf "$archive_name" "$dir"

  echo "'$archive_name' created succesfully"
else
  echo "'$archive_name' creation failed"
fi

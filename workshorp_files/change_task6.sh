f="$1"; t=$(stat -f %m "$f"); while sleep 2; do n=$(stat -f %m "$f"); [ "$n" != "$t" ] && echo "Файл '$f' изменён!" && t=$n; done

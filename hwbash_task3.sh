#!/bin/bash

[ -z "$1" ] && { echo "Использование: $0 <число>"; exit 1; }

if [ $1 -gt 0 ]; then
    echo "Положительное"
    i=1
    while [ $i -le $1 ]; do
        echo $i
        i=$((i+1))
    done
elif [ $1 -lt 0 ]; then
    echo "Отрицательное"
else
    echo "Ноль"
fi

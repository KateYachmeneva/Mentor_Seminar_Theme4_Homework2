#!/bin/bash

hello() { echo "Hello, $1"; }
sum() { echo $(($1+$2)); }

read -p "Введите слово: " word
read -p "Введите первое число: " n1
read -p "Введите второе число: " n2

hello "$word"
echo "Сумма: $((n1+n2))"

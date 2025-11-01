#!/bin/bash
if [ ! -f "input.txt" ]; then
    ls input.txt > error.log
    echo "input.txt уже существует"
fi
wc -l input.txt > output.txt

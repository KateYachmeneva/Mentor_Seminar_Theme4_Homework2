#!/bin/bash
bash first.sh &
bash second.sh &
wait
echo "✅ Оба скрипта завершились"


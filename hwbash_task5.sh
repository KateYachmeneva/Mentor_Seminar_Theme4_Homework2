#!/bin/bash
set -m 
sleep 30 &
sleep 60 &
sleep 90 &

jobs
fg %1
bg %2
jobs

#!/bin/bash
# Helper: run a command line in WSL bash with $SRC/$W set. Usage: wsl -e bash wrun.sh '<cmd>'
export W=/root/fv2gcc SRC=/root/fv2gcc/src
cd "$W"
eval "$1"

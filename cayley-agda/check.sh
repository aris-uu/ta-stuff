#!/bin/sh
# usage: ./check.sh [File.agda]   (run from the cayley-agda folder)
cd "$(dirname "$0")/src" && cmd //c "chcp 65001 >nul && agda ${1:-Everything.agda}"

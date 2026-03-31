#!/usr/bin/env bash

PROJECT_ROOT="$HOME/project-nullify"

export LFS="$PROJECT_ROOT/build"
export LFS_SOURCES="$LFS/sources"
export LFS_LOGS="$PROJECT_ROOT/logs"

export LFS_TGT="$(uname -m)-lfs-linux-gnu"

export PATH="$LFS/tools/bin:/usr/bin:/bin"

echo "[+] Environment loaded"
echo "LFS=$LFS"
echo "LFS_TGT=$LFS_TGT"

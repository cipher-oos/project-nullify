#!/usr/bin/env bash

# project lives in /root
PROJECT_ROOT="/root/project-nullify"

# LFS build lives under project
export PROJECT_ROOT
export LFS="$PROJECT_ROOT/build"
export LFS_SOURCES="$LFS/sources"
export LFS_LOGS="$PROJECT_ROOT/logs"

export LFS_TGT="$(uname -m)-lfs-linux-gnu"

export PATH="$LFS/tools/bin:/usr/bin:/bin"

echo "[+] Environment loaded"
echo "USER=$(whoami)"
echo "LFS=$LFS"
echo "LFS_TGT=$LFS_TGT"

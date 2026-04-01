#!/usr/bin/env bash
set -e

source "$(dirname "$0")/02-env.sh"

echo "[+] Creating LFS user..."

if ! id "lfs" &>/dev/null; then
    useradd -m lfs
    echo "[+] User created"
else
    echo "[+] User already exists"
fi

echo "[+] Creating directories..."

mkdir -pv "$LFS/tools"
mkdir -pv "$LFS/sources"

echo "[+] Setting ownership..."

chown -v lfs "$LFS"
chown -v lfs "$LFS/tools"
chown -v lfs "$LFS/sources"

echo "[+] Setting up environment for lfs user..."

cat > /home/lfs/.bash_profile << "EOF"
exec env -i HOME=$HOME TERM=$TERM PS1='\u:\w\$ ' /bin/bash
EOF

cat > /home/lfs/.bashrc << "EOF"
set +h
umask 022

LFS=/home/lfs/project-nullify/build
LC_ALL=POSIX
LFS_TGT=$(uname -m)-lfs-linux-gnu
PATH=$LFS/tools/bin:/usr/bin:/bin

export LFS LC_ALL LFS_TGT PATH
EOF

chown lfs:lfs /home/lfs/.bash_profile
chown lfs:lfs /home/lfs/.bashrc

echo "[+] Done"
echo "[+] Switch with: su - lfs"

#!/usr/bin/env bash
set -e

source "$(dirname "$0")/02-env.sh"

LFS_VERSION="12.4"

echo "[+] Using LFS version: $LFS_VERSION"

mkdir -pv "$LFS_SOURCES"
cd "$LFS_SOURCES"

echo "[+] Downloading lists..."
wget -nc https://www.linuxfromscratch.org/lfs/view/${LFS_VERSION}/wget-list
wget -nc https://www.linuxfromscratch.org/lfs/view/${LFS_VERSION}/md5sums

echo "[+] Fixing mirrors (no FTP)..."

# force HTTPS everywhere
sed -i 's|ftp://|https://|g' wget-list

# replace GNU mirror with stable one
sed -i 's|ftp.gnu.org|ftpmirror.gnu.org|g' wget-list

echo "[+] Downloading sources..."
wget -c -i wget-list

echo "[+] Verifying checksums..."
md5sum -c md5sums

echo "[+] Done"

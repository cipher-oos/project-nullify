#!/usr/bin/env bash
set -e

echo "[+] project-nullify host setup"

echo "[+] Cleaning metadata..."
dnf clean all
dnf makecache

echo "[+] Installing Development Tools group..."
dnf group install -y "Development Tools" || true

echo "[+] Installing required packages..."
dnf install -y \
  bison \
  gawk \
  texinfo \
  wget \
  git \
  python3 \
  perl \
  tar \
  xz

echo "[+] Verifying toolchain..."

bash --version | head -n1
gcc --version | head -n1
make --version | head -n1

echo "[+] Host setup complete"


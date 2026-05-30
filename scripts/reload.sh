#!/usr/bin/env bash
set -euo pipefail

make clean
make CC=clang LLVM=1

sudo env CC=clang LLVM=1 make install
sudo depmod -a

sudo modprobe -r hid_hori 2>/dev/null || true
sudo modprobe hid_hori

echo "Driver ricaricato. Scollega e ricollega il volante."

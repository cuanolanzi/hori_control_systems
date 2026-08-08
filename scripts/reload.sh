#!/usr/bin/env bash
set -euo pipefail

make clean
make CC=clang LLVM=1

sudo env CC=clang LLVM=1 make install
sudo depmod -a

sudo make udev-rules
sudo udevadm control --reload-rules
sudo udevadm trigger

sudo modprobe -r hid_hori 2>/dev/null || true
sudo modprobe hid_hori

echo "Driver e regole udev ricaricati. Scollega e ricollega il volante."

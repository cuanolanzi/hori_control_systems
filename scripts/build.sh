#!/usr/bin/env bash
set -euo pipefail

make clean
make CC=clang LLVM=1

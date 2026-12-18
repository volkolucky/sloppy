#!/usr/bin/env bash
set -Eeuo pipefail
cd -- "$(dirname -- "$(readlink -f -- "$0")")"
for tool in cmake protoc c++; do
  if ! command -v "$tool" >/dev/null 2>&1; then
    echo "Missing $tool. Install base-devel cmake protobuf lua54 abseil-cpp." >&2
    exit 1
  fi
done
cmake -S . -B build -DCMAKE_BUILD_TYPE=Release -DSLOPPY_PROTO_SHARED=ON
cmake --build build --parallel "${JOBS:-4}"

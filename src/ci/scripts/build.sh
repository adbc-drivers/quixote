#!/usr/bin/env bash
# Copyright (c) 2026 ADBC Drivers Contributors
# SPDX-License-Identifier: MIT

set -euo pipefail
cd "$(dirname "$0")/../.."
mode=$1
platform=$2
arch=$3
dir="build/ci-$mode-$platform-$arch"
targets=(quixote_adbc_shared)
case "$mode" in
  test)
    config=Debug
    # Match Quixote's Windows test preset for the allocation failure tests.
    if [[ "$platform" == windows ]]; then
      config=RelWithDebInfo
    fi
    # stack_depth needs a nesting depth to fit on a small stack, which
    # unoptimized frames on macOS arm64 do not.
    if [[ "$platform" == macos ]]; then
      config=RelWithDebInfo
    fi
    testing=ON
    targets+=(adbc_test adbc_alloc_test stack_depth_test adbc_dlopen_test)
    ;;
  release) config=Release; testing=OFF ;;
  *) exit 2 ;;
esac

options=(-G Ninja)
case "$platform" in
  linux) library=libquixote_adbc.so ;;
  macos) library=libquixote_adbc.dylib ;;
  windows)
    library=quixote_adbc.dll
    case "$arch" in
      amd64) target=x64 ;;
      arm64) target=ARM64 ;;
      *) exit 2 ;;
    esac
    options=(-A "$target" -T ClangCL)
    library="$config/$library"
    ;;
  *) exit 2 ;;
esac

cmake_cmd=(cmake)
if command -v pixi >/dev/null; then
  cmake_cmd=(pixi exec -s cmake -s ninja cmake)
fi
"${cmake_cmd[@]}" -S quixote -B "$dir" \
  -DCMAKE_BUILD_TYPE="$config" -DBUILD_TESTING="$testing" \
  -DQUIXOTE_BUILD_ADBC=ON -DQUIXOTE_BUILD_PARQUET=ON "${options[@]}"
"${cmake_cmd[@]}" --build "$dir" --config "$config" --target "${targets[@]}"
cp "$dir/$library" "build/libadbc_driver_quixote.${library##*.}"

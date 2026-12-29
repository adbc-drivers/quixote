#!/usr/bin/env bash
# Copyright (c) 2026 ADBC Drivers Contributors
# SPDX-License-Identifier: MIT

set -euo pipefail
cd "$(dirname "$0")/../.."
ctest_cmd=(ctest)
if command -v pixi >/dev/null; then
  ctest_cmd=(pixi exec -s cmake ctest)
fi
config=Debug
if [[ "$1" == windows || "$1" == macos ]]; then
  config=RelWithDebInfo
fi
"${ctest_cmd[@]}" --build-config "$config" --test-dir "build/ci-test-$1-$2" -L '^adbc$' --no-tests=error --output-on-failure

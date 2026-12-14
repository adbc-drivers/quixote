#!/usr/bin/env bash
# Copyright (c) 2026 ADBC Drivers Contributors
# SPDX-License-Identifier: MIT

set -euo pipefail
cd "$(dirname "$0")/../.."
for file in license.tpl quixote/{LICENSE,NOTICE} quixote/third_party/{adbc/{LICENSE,NOTICE},licenses/{arrow-LICENSE,arrow-NOTICE,unicode-LICENSE,thrift-LICENSE,thrift-NOTICE,zstd-LICENSE}}.txt; do
  printf '\n%s\n\n' "$file"
  cat "$file"
done

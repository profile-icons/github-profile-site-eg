#!/usr/bin/env bash
set -euo pipefail

src_dir="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$src_dir"

test -f i18n/Cargo.lock

{
  printf '%s\n' \
    'i18n-bundle-v2' \
    'rust=1.100.0' \
    'runner=ubuntu-24.04'

  git ls-files -z -- \
    i18n/ \
    .cargo/ \
    rust-toolchain \
    rust-toolchain.toml \
    scripts/i18n-key.sh \
    scripts/build-i18n.sh \
    scripts/run-i18n.sh \
    scripts/setup-onnx.sh |
    LC_ALL=C sort -z |
    xargs -0 sha256sum
} | sha256sum | cut -d' ' -f1

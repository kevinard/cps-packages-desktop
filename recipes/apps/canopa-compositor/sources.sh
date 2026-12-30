#!/bin/sh
# Write canopa-compositor-f1a11e6fa4-vendor.tar.gz, the crates (and the Smithay fork)
# that the Niri fork's Cargo.lock names, into DIR.
# Run by tools/build.sh and tools/update-pins.sh; see tools/cargo-vendor.sh.
set -eu
exec "$(dirname -- "$0")/../../../tools/cargo-vendor.sh" "$(dirname -- "$0")" "${1:?usage: sources.sh DIR}" \
    canopa-compositor-f1a11e6fa4-vendor.tar.gz niri-f1a11e6fa47915500f985f52f614e9dd255abf44.tar.gz

#!/bin/sh
# Write canopa-6ad43e010f-vendor.tar.gz, the crates (and the git forks: Iced, winit,
# exwlshelleventloop, reis, Niri's IPC crates) that Canopa's Cargo.lock names, into DIR.
# Run by tools/build.sh and tools/update-pins.sh; see tools/cargo-vendor.sh.
set -eu
exec "$(dirname -- "$0")/../../../tools/cargo-vendor.sh" "$(dirname -- "$0")" "${1:?usage: sources.sh DIR}" \
    canopa-6ad43e010f-vendor.tar.gz canopa-6ad43e010f4b184c20b937f05ee47a760ce836c6.tar.gz

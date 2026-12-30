# library/qpdf

- Upstream: https://qpdf.org/ (repository: https://github.com/qpdf/qpdf)
- Releases: https://github.com/qpdf/qpdf/releases
- Source: the project's GitHub release asset; its SHA-256 matches the
  release's `qpdf-12.4.4.sha256`.
- Book: https://www.linuxfromscratch.org/blfs/view/systemd/general/qpdf.html
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/qpdf

In this tree for `apps/canopa`: its print workers load `libqpdf.so.30` at
run time and use qpdf's C API to lay out pages.

## Build

CMake without the static library or the manual, which needs Sphinx and
TeX. GnuTLS is the only crypto provider, as on Arch; without
`USE_IMPLICIT_CRYPTO=OFF` qpdf would also link OpenSSL when it finds it.
The recipe publishes `library/qpdf` (`libqpdf`, headers, CMake and
pkg-config files) and `apps/qpdf` (`qpdf`, `fix-qdf`, `zlib-flate`, their
man pages and shell completions). The README and the example programs'
sources are left out.

## Tests

`ctest` runs the whole suite. The image comparisons need Ghostscript and
libtiff's tools and stay off, as they are by default.

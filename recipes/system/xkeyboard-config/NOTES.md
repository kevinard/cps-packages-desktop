# system/xkeyboard-config

- Upstream: https://gitlab.freedesktop.org/xkeyboard-config/xkeyboard-config
- Releases: https://gitlab.freedesktop.org/xkeyboard-config/xkeyboard-config/-/releases
- Source: GitLab's archive of the `xkeyboard-config-2.49` tag. x.org's
  release directory stops at 2.48, and the BLFS mirror's 2.49 `.tar.xz`
  holds the same tree as the archive (checked file by file).
- Book: https://www.linuxfromscratch.org/blfs/view/13.1-systemd/x/xkeyboard-config.html

## Build

Configured directly with `--prefix=/usr` without `devel/xorg-build-config`,
`devel/util-macros`, or `devel/xorgproto`.

## Tests

`tests/test_xkb_symbols.py` (which invokes X11 `xkbcomp`) is removed under
Canopa's Wayland-only policy; `meson test` still runs all `libxkbcommon`,
rules, and regression pytest suites.

## License

`COPYING` collects HPND-sell-variant, X11, MIT-open-group, MIT (Sun),
HPND (SGI) and xkeyboard-config-Zinoviev notices. The notice on
`symbols/hu` (Soós Péter, Andras Timar) has no SPDX identifier and is
`LicenseRef-xkeyboard-config-hu`; its text is in the installed
`COPYING`.

# library/gtk3

- Upstream: https://gitlab.gnome.org/GNOME/gtk (gtk-3-24 branch)
- Releases: https://download.gnome.org/sources/gtk/3.24/
- Source: GNOME's release server.
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/gtk3

## Build

Wayland and Broadway backends (`-D x11_backend=false`), introspection, man
pages (xsltproc and the DocBook stylesheets), cloud providers in the file
chooser. X11 is disabled under Canopa's Wayland-only policy.
Off until their libraries are in the tree: colord (`-D colord=no`), CUPS
(`-D print_backends=file,lpr`, so the file and lpr backends only), Tracker 3
search (`-D tracker3=false`, Arch carries a patch for the legacy Tracker
option, not needed here). Each needs a revision bump to enable. The
gtk-doc reference and the examples are off.

Packages:

- `library/gtk3`: libraries, GIR, settings schemas, translations, the
  input method modules, `settings.ini` (Adwaita theme and icons, Adwaita
  Sans font, as Arch), and `gtk-query-immodules-3.0` with the `immodules`
  trigger. GTK 3 loads its input method modules (Wayland `text-input`,
  XIM, ...) only through `immodules.cache`, so the tool and trigger live
  with the library rather than in `apps/gtk3`.
  The library package also ships the keyboard bindings and multipress
  configuration. Its development files include the Autoconf macros.
- `apps/gtk3`: `gtk-builder-tool`, `gtk-launch`, `gtk-query-settings`,
  `gtk-encode-symbolic-svg`, `broadwayd`, and their man pages.
- `apps/gtk3-demos`: `gtk3-demo`, `gtk3-widget-factory`,
  `gtk3-icon-browser` and their data.

GTK 3 also builds `gtk-update-icon-cache`; the script deletes it, since
`apps/gtk-update-icon-cache` comes from GTK 4's build (as in Arch), and
the library requires that package for the icon cache trigger.

The library requires the runtime data GTK reads: the Adwaita icon theme
and fonts, hicolor, shared-mime-info, and librsvg for SVG icons. Images
should also install `library/dconf` (the GSettings backend), which Arch
lists as a dependency.

## Tests

Disabled (`-D tests=false`): GTK 3's test suite targets X11/Xvfb and X11 is
disabled here.

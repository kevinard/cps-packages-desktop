# Canopa OS Desktop packages

Build recipes for the first-party Canopa Desktop environment and desktop
platform services, published under the `canopa-desktop` publisher with
[CPS](https://github.com/kevinard/cps).

Core OS packages live in [cps-packages](https://github.com/kevinard/cps-packages)
(`canopa`), and third-party ecosystem packages live in
[cps-packages-extra](https://github.com/kevinard/cps-packages-extra)
(`canopa-extra`). This repository is configured declaratively by
[repo.kdl](repo.kdl) and managed with
[canopa-tools](https://github.com/kevinard/canopa-tools).

## Layout

| Path | What it holds |
| --- | --- |
| `repo.kdl` | Declarative tree configuration (`publisher`, `worker-environment`, `upstream`, `forbid-prefix`). |
| `cps.pin` | Exact CPS commit this tree is written for. |
| `canopa-tools.pin` | Commit of canopa-tools that runs this tree. |
| `recipes/CATEGORY/NAME/` | One recipe: `build.kdl`, manifest templates, `NOTES.md`, and checked-in sources/patches. |
| `tools/` | `canopa-tools.sh` (run the pinned canopa-tools), `cps.sh` (locate/build pinned `cps`), `bump-cps.sh`, and `cargo-vendor.sh` / `go-vendor.sh` for `sources.sh`. |
| `.cache/` | Build outputs, keys, distfiles, and local repository. Git-ignored. |

## Quickstart

Requires an x86_64 Linux host with Bubblewrap, unprivileged user namespaces,
and a built `canopa` repository under `../cps-packages/.cache` (override with
`--upstream canopa=DIR` or `CPS_TREE_UPSTREAM_CANOPA`):

```sh
tools/canopa-tools.sh check               # pins, build order, and manifest rules
tools/canopa-tools.sh try CATEGORY/NAME   # build and sign one recipe without publishing
tools/canopa-tools.sh build --keep-going  # build and publish new or changed recipes
tools/canopa-tools.sh image [PACKAGE...]  # install into a scratch image and verify
```

## Day-to-day

```sh
tools/canopa-tools.sh bump recipes/CATEGORY/NAME  # bump revision before editing a published version
$EDITOR recipes/CATEGORY/NAME/build.kdl
tools/canopa-tools.sh update-pins recipes/CATEGORY/NAME
tools/canopa-tools.sh try CATEGORY/NAME
tools/canopa-tools.sh build CATEGORY/NAME
tools/canopa-tools.sh check
```

See [CONTRIBUTING.md](CONTRIBUTING.md) for recipe conventions.

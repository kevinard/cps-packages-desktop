# Recipe conventions and policy

Every recipe in `cps-packages-desktop` follows the same core conventions as
[cps-packages](https://github.com/kevinard/cps-packages/blob/main/CONTRIBUTING.md),
adapted for the `canopa-desktop` publisher. `tools/canopa-tools.sh check`
enforces the machine-checkable rules.

## Layout and naming

- One recipe per directory: `recipes/CATEGORY/NAME/build.kdl`, with manifest
  templates, `NOTES.md`, patches, and config fragments next to it.
- Do not duplicate a package name already published by `canopa` in
  `cps-packages`.
- Every package template declares `publisher="canopa-desktop"`.
- Every committed recipe's `toolchain` block pins `canopa` with the all-zero
  digest and uses unqualified `package` requests; `canopa-tools build` and
  `canopa-tools try` inject and repin live `canopa` and `canopa-desktop` catalogs
  in the staged copy at build time.
- Put the package version in the recipe's `version` node (with
  `upstream-version`), and omit `version` in manifest templates. Revisions
  start at `1` on `main`; release branches append `.NAME.N`.
- `epoch` is the upstream release timestamp (`SOURCE_DATE_EPOCH`).
- Packages never ship files under `/var`. Use `tmpfiles.d` and `sysusers.d`.

## Pins, tests, and notes

- Never edit manifest or source digests by hand; run
  `tools/canopa-tools.sh update-pins recipes/CATEGORY/NAME`.
- Keep a `NOTES.md` next to every recipe explaining the source choice, patches,
  build options, and any skipped tests.
- Run upstream tests in the recipe and do not ignore their exit status. Skip
  only individual tests that cannot pass in the offline Bubblewrap sandbox,
  with a comment and a note in `NOTES.md`.

## The pins

`cps.pin` tracks the exact CPS commit this tree is written for, kept aligned
with `cps-packages`. To move to another commit:

```sh
[CPS_SOURCE=PATH-or-URL] tools/bump-cps.sh COMMIT
```

`canopa-tools.pin` names the canopa-tools commit. Edit it to move to another
one, and check that its own `cps.pin` is not newer than this one.

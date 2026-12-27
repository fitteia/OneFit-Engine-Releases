# Making a suite release

The whole path, from changes on `unstable` to a published suite. Each
component's own steps live in its repository; this file is the order they
go in. GitHub Actions do not run for the private repositories (OFE-Go,
OFE-GUI): their releases are built and published from a maintainer's
machine. The public repositories (OFE-Plot, OFE-C, OFE-Raku, this one) keep
their workflows.

## Numbers

- Each component has its own version: OFE-Plot `vA.B.C`, OFE-C `vA.B.C`
  (major.minor = its LIBNUMBER), OFE-Raku `A.B.C` (no `v`), OFE-Go `vA.B.C`,
  OFE-GUI `vA.B.C`.
- The suite is `suite-X.Y.Z` with X.Y.Z = the GUI's version, never lower
  than any component's. The private tap is tagged with the same number.
- A pre-release has a `-` (`v0.6.0-pre1`, `v0.6.0-rc1`): a tag on
  `unstable`, published as a GitHub pre-release, never "latest". Final
  versions are tagged on `main`.

## Branches

Work lands on `unstable`. A release fast-forwards `main` to `unstable`
(`git merge --ff-only`, no merge commits) and is tagged on `main`.

## Steps

### 0. What goes in

For each component, `git log LASTTAG..origin/unstable`: everything pushed
since its last release is part of this one.

### 1. Test

On `unstable`, with the version bumps committed (OFE-Raku: `META6.json` and
the man page):

- OFE-C: `make test`.
- OFE-Plot: `go test ./...`.
- OFE-Go: `go vet ./...`, `go test -race ./...`, and real fits on a Debian
  host.
- OFE-GUI: `go test ./...`, `node --test tools/*.test.cjs`, and the Go
  tests on Windows.
- OFE-Raku: its full suite (`prove --ext .rakutest`) on a Debian host.
- The three engines against each other: `onefite-raku test parity` (122
  fits).

Then check the docs: every option, default or command changed since the
last release is right in the READMEs, `docs/`, helper scripts and
packaging notes.

### 2. Main

In each component: fast-forward `main` to `unstable`; push `main` and
`unstable`.

### 3. Tags and component releases

In this order, each annotated, on `main`, pushed before the next one:

1. **OFE-Plot** `vA.B.C`: its release workflow builds and attaches the
   binaries.
2. **OFE-C** `vA.B.C`. Then pin it where the engines read it: OFE-Go
   `scripts/pin-engine.sh onefite-c-code vA.B.C` (`engine-sources.txt`) and
   OFE-Raku `packaging/rakupp/sources.lock`. A new OFE-Plot is pinned in
   OFE-Go's and OFE-GUI's `go.mod` (with `go mod vendor`) and in OFE-Raku's
   `INSTALL` (`PLOT-GO-VERSION`). Pins are commits on `unstable`, so they go
   through steps 1-2 before the tags below.
3. **OFE-Raku** `A.B.C`. Create its release page at once:
   `gh release create A.B.C -R fitteia/OneFit-Engine --verify-tag --latest`
   with notes; its workflow then attaches the OFE-Rakupp `.deb` packages
   (arm64, amd64) and their `.sha256` files.
4. **OFE-Go** `vA.B.C`, then
   `scripts/release-local.sh vA.B.C --dry-run` and
   `scripts/release-local.sh vA.B.C`: the CI checks on a clean clone of the
   tag, both `.deb`, the macOS archives and the source package, built with
   the current Go, published as the tag's GitHub release.
5. **OFE-GUI** `vA.B.C`, then the same `scripts/release-local.sh` (with
   `WIN_HOST` set to a Windows machine with Go, Git for Windows and Inno
   Setup 6): also the six binaries and zips, the Mac app and the Windows
   installer, built, Go-tested and install-tested on Windows.

### 4. Private tap (`homebrew-onefite`)

```sh
scripts/bump.sh vGO vGUI RAKU
scripts/bump.sh vGO vGUI RAKU --commit
git push origin main vGUI
```

It reads each formula's tag, revision and version, the OFE-Rakupp archive
and the plot-go pins from GitHub, and stops if something is not published
yet. The README's "Version X" paragraph is written by hand first.

### 5. This repository: the public suite

1. Update the README: the version paragraph and the examples (apt line,
   source request, the commands below) to the new suite.
2. Gather the files and set the formulas:

   ```sh
   scripts/make-suite-release.sh suite-X.Y.Z vGO vGUI vPLOT RAKU
   ```

   The files go to `build/suite-X.Y.Z/`, each checked against the digest
   GitHub records for it; `Formula/` and `Casks/` point at the new
   archives.
3. Test the formulas on macOS before anyone can install them: push a
   branch `formula-test/suite-X.Y.Z`; the "Homebrew formula test" workflow
   installs the OFE-Rakupp formula and runs a real fit. The OFE-Go and
   OFE-GUI formulas are tested with `brew install` on a Mac.
4. Commit `Formula` and `Casks` on `main` and push. Publish right after:

   ```sh
   scripts/make-suite-release.sh --publish suite-X.Y.Z vGO vGUI vPLOT RAKU
   ```

   Pushed formulas point at the suite's files, which exist only once it is
   published: a `brew upgrade` in between fails.
5. Check the published release without credentials: every file downloads
   and matches `SHA256SUMS`.

An interrupted `--publish` leaves a draft: upload the missing files
(`gh release upload --clobber`) and publish it
(`gh release edit suite-X.Y.Z --draft=false --latest`) rather than
running the script again.

### 6. Installed hosts

Upgrade the test hosts from the published suite.

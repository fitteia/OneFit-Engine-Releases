# Making a suite release

The whole path, from changes on `unstable` to a published suite. Each
component's own steps live in its repository; this file is the order they
go in.

**GitHub Actions:** the private repositories (OFE-Go, OFE-GUI, the private
tap) never use them: every test runs, and every file is built, checked and
uploaded, from a maintainer's machine and the test hosts (Debian VMs, a
Mac, a Windows machine). The public repositories (OFE-C, OFE-Raku,
OFE-Plot, this one) have free Actions: their `ci.yml` tests run on every
push, and their release workflows start only by hand (Actions → Run
workflow, on the tag). A workflow's files are checked before they are
published, and the tests a release needs are also run locally and on the
test hosts; each workflow step below has a by-hand alternative.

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

1. **OFE-Plot** `vA.B.C`: run its Release workflow by hand on the tag, or
   on a clean checkout of the tag: `go test ./...`,
   `VERSION=A.B.C scripts/build-release.sh` (every platform into `dist/`),
   then `gh release create vA.B.C dist/* --verify-tag --generate-notes`
   (add `--prerelease` for a tag with a `-`).
2. **OFE-C** `vA.B.C`. Then pin it where the engines read it: OFE-Go
   `scripts/pin-engine.sh onefite-c-code vA.B.C` (`engine-sources.txt`) and
   OFE-Raku `packaging/rakupp/sources.lock`. A new OFE-Plot is pinned in
   OFE-Go's and OFE-GUI's `go.mod` (with `go mod vendor`) and in OFE-Raku's
   `INSTALL` (`PLOT-GO-VERSION`). Pins are commits on `unstable`, so they go
   through steps 1-2 before the tags below.
3. **OFE-Raku** `A.B.C`. Create its release page at once:
   `gh release create A.B.C -R fitteia/OneFit-Engine --verify-tag --latest`
   with notes. Then run its "OFE-Rakupp packages" workflow by hand on the
   tag: it builds both `.deb` (arm64, amd64), tests a clean install and an
   upgrade offline, builds the Apple Silicon archive, runs the parity
   suite on a Mac and attaches the `.deb`, `.tar.gz` and `.sha256` files.
   Check them against a local build. By hand instead, on a clean checkout
   of the tag:
   - each `.deb` on Debian 13 in the `ofe-rakupp-builder` image
     (`docker build --target builder --tag ofe-rakupp-builder
     packaging/rakupp`, then `packaging/rakupp/build.sh` in it with
     `OFE_RAKUPP_RELEASE=A.B.C`), once on arm64 and once on amd64. Then
     `sha256sum onefite-rakupp_*.deb > onefite-rakupp_ARCH.sha256` for each;
   - test a clean install and an upgrade offline, in a container with no
     network (the `package-test` target of the same Dockerfile);
   - the Apple Silicon archive on the Mac:
     `packaging/rakupp/build-macos.sh SOURCE A.B.C OUTDIR`;
   - `gh release upload A.B.C` with the `.deb`, `.tar.gz` and `.sha256`
     files.
4. **OFE-Go** `vA.B.C`, then
   `scripts/release-local.sh vA.B.C --dry-run` and
   `scripts/release-local.sh vA.B.C`: the same checks as `ci.yml`, on a
   clean clone of the tag, both `.deb`, the macOS archives and the source
   package, built with the current Go, published as the tag's GitHub
   release.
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
3. Test the formulas on the Mac before anyone can install them. Their
   suite downloads do not exist yet, so copy each formula into a local
   tap (`brew tap-new --no-git ofetest/local`) with its `url` changed to
   the same file (same sha256) on its component release, then
   `brew install --formula ofetest/local/NAME`, `brew test`, and a real
   fit with each engine. Remove the tap afterwards
   (`brew untap ofetest/local`). The "Homebrew formula test" workflow,
   run by hand, does the same for the OFE-Rakupp formula on a GitHub
   Mac.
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

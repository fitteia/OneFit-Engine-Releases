#!/usr/bin/env bash
# Assembles an OFE suite release from the components' own releases:
#
#   scripts/make-suite-release.sh SUITE GO GUI PLOT RAKU            prepare
#   scripts/make-suite-release.sh --publish SUITE GO GUI PLOT RAKU  and publish
#
#   e.g. scripts/make-suite-release.sh suite-0.4.0 v0.4.0 v0.4.0 v1.2.0 1.1.0
#
# A SUITE with a "-" (suite-0.6.0-pre1, from component pre-release tags such
# as v0.6.0-pre1) is published as a GitHub pre-release: never "latest", and
# the Homebrew formulas are left alone (brew users stay on the last final
# suite). `onefite update --pre` / `onefite-gui -update-pre` offer it.
#
# It fetches into build/SUITE/ (a file already there is not fetched again,
# but is still checked, so it must be the release asset itself):
#   from fitteia/OneFit-Engine-go   (private: gh must be logged in with access)
#     onefite-go_V_amd64.deb, onefite-go_V_arm64.deb
#     onefite-go-V-darwin-arm64.tar.gz, onefite-go-V-darwin-amd64.tar.gz
#   from fitteia/OneFit-Engine-GUI  (private)
#     onefite-go-gui_V_amd64.deb, onefite-go-gui_V_arm64.deb
#     onefite-gui-V-OS-ARCH.zip (six), onefite-go-gui-V-darwin-ARCH.tar.gz (two)
#     onefite-gui-setup-V.exe (the Windows installer, since v0.5.14)
#     ofe-gui-app-V.zip (OFE-GUI.app, the macOS start icon)
#   from fitteia/OneFit-Engine-plot (public)
#     plot-go-V-OS-ARCH.zip (six)
#   from fitteia/OneFit-Engine      (public; OFE-Raku, since 1.3.1)
#     onefite-rakupp_V_amd64.deb, onefite-rakupp_V_arm64.deb
# checks every file against the SHA-256 digest GitHub records for its
# release asset (the zips also against their release's SHA256SUMS, the
# installer against SHA256SUMS-setup.txt, the OFE-Raku packages against
# their onefite-rakupp_ARCH.sha256),
# writes SHA256SUMS and the release notes, and sets Formula/*.rb and
# Casks/ofe-gui.rb to this suite's archives (url, sha256, version). Commit
# and push Formula/ and Casks/, then --publish creates the GitHub release
# SUITE here with its tag at that commit, so the tag holds this suite's
# formulas and cask (it refuses to run while Formula/ or Casks/ is
# uncommitted or HEAD is not origin/main).
# Runs on macOS (bash 3.2, BSD tools) and Linux.
set -euo pipefail

publish=""
if [ "${1:-}" = "--publish" ]; then publish=1; shift; fi
[ $# -eq 5 ] || { sed -n '2,8p' "$0" | sed 's/^# \{0,1\}//' >&2; exit 2; }
suite="$1" go_tag="$2" gui_tag="$3" plot_tag="$4" raku_version="${5#v}"
go_v="${go_tag#v}" gui_v="${gui_tag#v}" plot_v="${plot_tag#v}"
prerelease=""
case "${suite#suite-}" in *-*) prerelease=1 ;; esac
here_repo=fitteia/OneFit-Engine-Releases
go_repo=fitteia/OneFit-Engine-go
gui_repo=fitteia/OneFit-Engine-GUI
plot_repo=fitteia/OneFit-Engine-plot
raku_repo=fitteia/OneFit-Engine

cd "$(dirname "$0")/.."
stage="build/$suite"
mkdir -p "$stage"
sha256() { if command -v sha256sum >/dev/null; then sha256sum "$1"; else shasum -a 256 "$1"; fi | awk '{print $1}'; }

platforms="linux-amd64 linux-arm64 darwin-amd64 darwin-arm64 windows-amd64 windows-arm64"
# (a pre-release package is 0.6.0~pre1, but GitHub renames "~" to "." in
# asset names: onefite-go_0.6.0.pre1_amd64.deb)
go_files="onefite-go_${go_v//-/.}_amd64.deb onefite-go_${go_v//-/.}_arm64.deb onefite-go-$go_v-darwin-arm64.tar.gz onefite-go-$go_v-darwin-amd64.tar.gz"
gui_files="onefite-go-gui_${gui_v//-/.}_amd64.deb onefite-go-gui_${gui_v//-/.}_arm64.deb onefite-go-gui-$gui_v-darwin-arm64.tar.gz onefite-go-gui-$gui_v-darwin-amd64.tar.gz onefite-gui-setup-$gui_v.exe ofe-gui-app-$gui_v.zip"
raku_files="onefite-rakupp_${raku_version//-/.}_amd64.deb onefite-rakupp_${raku_version//-/.}_arm64.deb"
raku_macos="onefite-rakupp-$raku_version-darwin-arm64.tar.gz"
raku_install="Debian package or from source"
raku_assets="$(gh release view "$raku_version" -R "$raku_repo" --json assets --jq '.assets[].name')"
if printf '%s\n' "$raku_assets" | grep -Fxq "$raku_macos"; then
  raku_files="$raku_files $raku_macos"
  raku_install="Debian package, Apple Silicon macOS package, or from source"
else
  raku_macos=""
fi
plot_files=""
for p in $platforms; do
  gui_files="$gui_files onefite-gui-$gui_v-$p.zip"
  plot_files="$plot_files plot-go-$plot_v-$p.zip"
done

# fetch REPO TAG FILE...: each FILE not yet in the stage, from REPO's TAG release
fetch() {
  repo="$1" tag="$2"; shift 2
  for f in "$@"; do
    if [ -f "$stage/$f" ]; then
      echo "    have  $f"
    else
      echo "    fetch $f ($repo $tag)"
      gh release download "$tag" -R "$repo" -p "$f" -D "$stage"
    fi
  done
}
# digests REPO TAG FILE...: FILE against the SHA-256 digest GitHub records
# for that asset of REPO's TAG release (every component; OFE-Go has no
# SHA256SUMS of its own)
digests() {
  repo="$1" tag="$2"; shift 2
  list="$(mktemp)"
  gh api "repos/$repo/releases/tags/$tag" --jq '.assets[] | "\(.digest) \(.name)"' > "$list"
  for f in "$@"; do
    want="$(awk -v f="$f" '$2 == f {print $1}' "$list")"
    case "$want" in
      sha256:*) ;;
      *) echo "$f: $repo $tag has no SHA-256 digest for it" >&2; rm -f "$list"; exit 1 ;;
    esac
    [ "sha256:$(sha256 "$stage/$f")" = "$want" ] || { echo "$f does not match its digest on $repo $tag" >&2; rm -f "$list"; exit 1; }
  done
  rm -f "$list"
  echo "    $repo $tag: GitHub asset digests match"
}
# verify [-s SUMSFILE] REPO TAG FILE...: FILE against REPO's TAG release
# SHA256SUMS (or SUMSFILE, an asset of that release in the same format)
verify() {
  sumsname=SHA256SUMS
  if [ "$1" = -s ]; then sumsname="$2"; shift 2; fi
  repo="$1" tag="$2"; shift 2
  sums="$(mktemp)"
  gh release download "$tag" -R "$repo" -p "$sumsname" -O "$sums" --clobber
  for f in "$@"; do
    # (a sums file written on Windows ends its lines with CR LF)
    want="$(awk -v f="$f" '{ sub(/\r$/, "") } $2 == f {print $1}' "$sums")"
    [ -n "$want" ] || { echo "$f is not in $repo $tag's $sumsname" >&2; rm -f "$sums"; exit 1; }
    [ "$(sha256 "$stage/$f")" = "$want" ] || { echo "$f does not match $repo $tag's $sumsname" >&2; rm -f "$sums"; exit 1; }
  done
  rm -f "$sums"
  echo "    $repo $tag: $sumsname match"
}

echo "==> $suite in $stage"
# shellcheck disable=SC2086
fetch "$go_repo" "$go_tag" $go_files
# shellcheck disable=SC2086
fetch "$gui_repo" "$gui_tag" $gui_files
# shellcheck disable=SC2086
fetch "$plot_repo" "$plot_tag" $plot_files
# shellcheck disable=SC2086
fetch "$raku_repo" "$raku_version" $raku_files
# shellcheck disable=SC2086
digests "$go_repo" "$go_tag" $go_files
# shellcheck disable=SC2086
digests "$gui_repo" "$gui_tag" $gui_files
# shellcheck disable=SC2086
digests "$plot_repo" "$plot_tag" $plot_files
# shellcheck disable=SC2086
digests "$raku_repo" "$raku_version" $raku_files
# shellcheck disable=SC2086
verify "$gui_repo" "$gui_tag" $(for p in $platforms; do echo "onefite-gui-$gui_v-$p.zip"; done)
verify -s SHA256SUMS-setup.txt "$gui_repo" "$gui_tag" "onefite-gui-setup-$gui_v.exe"
# shellcheck disable=SC2086
verify "$plot_repo" "$plot_tag" $plot_files
for a in amd64 arm64; do
  verify -s "onefite-rakupp_$a.sha256" "$raku_repo" "$raku_version" "onefite-rakupp_${raku_version//-/.}_$a.deb"
done
if [ -n "$raku_macos" ]; then
  verify -s "$raku_macos.sha256" "$raku_repo" "$raku_version" "$raku_macos"
fi

all="$go_files $gui_files $plot_files $raku_files"
# shellcheck disable=SC2086
(cd "$stage" && for f in $all; do printf '%s  %s\n' "$(sha256 "$f")" "$f"; done) > "$stage/SHA256SUMS"

# the banner, light or dark with the reader's theme (release notes need full addresses)
art="https://raw.githubusercontent.com/$here_repo/main/assets"
cat > "$stage/NOTES.md" <<EOF
<p align="center"><picture><source media="(prefers-color-scheme: dark)" srcset="$art/social-preview-dark.png"><img src="$art/social-preview.png" alt="OneFit Engine: OFE-Raku, OFE-Go, OFE-GUI, OFE-Plot" width="640"></picture></p>

OneFit Engine suite **${suite#suite-}**${prerelease:+ (pre-release: for testing; Homebrew stays on the last final suite)}:

| Component | Version | Source |
| --- | --- | --- |
| OFE-Go (\`onefite\`, the command line) | $go_v | on request: pj.sebastiao@gmail.com |
| OFE-GUI (\`onefite-gui\`, in the browser) | $gui_v | on request: pj.sebastiao@gmail.com |
| OFE-Plot (\`plot-go\`, the plots) | $plot_v | [OneFit-Engine-plot $plot_tag](https://github.com/$plot_repo/tree/$plot_tag) |
| OFE-Raku (\`onefite-rakupp\`, the reference engine; $raku_install) | $raku_version | [OneFit-Engine $raku_version](https://github.com/$raku_repo/tree/$raku_version) |

The engine libraries the OFE-Go packages build on install (OneFit-Engine-C, OneFit-Engine-minuit, OneFit-Engine-ext-florence) are public; the packages carry their pinned sources.

Videos (introduction, remote hosts, fits and batches): [OneFit-Engine-Videos](https://github.com/fitteia/OneFit-Engine-Videos).

**Licences.** Everything in this release is distributed under the Artistic License 2.0. For OFE-Go and OFE-GUI a separate commercial licence is in preparation (dual licensing); to be told when it is available, write to pj.sebastiao@gmail.com. The NOTICE in each package says what applies; third-party components keep their own licences.

How to install on Linux, macOS (Homebrew) and Windows: see the [README](https://github.com/$here_repo#readme). Check downloads against \`SHA256SUMS\`.
EOF

# Formula FILE ARCHIVE_PREFIX VERSION: urls, sha256s and version for this suite
set_formula() {
  file="$1" prefix="$2" version="$3"
  arm="$(sha256 "$stage/$prefix-$version-darwin-arm64.tar.gz")"
  intel="$(sha256 "$stage/$prefix-$version-darwin-amd64.tar.gz")"
  base="https://github.com/$here_repo/releases/download/$suite"
  SUITE_ARM_URL="$base/$prefix-$version-darwin-arm64.tar.gz" SUITE_ARM_SHA="$arm" \
  SUITE_INTEL_URL="$base/$prefix-$version-darwin-amd64.tar.gz" SUITE_INTEL_SHA="$intel" \
  SUITE_VERSION="$version" perl -0pi -e '
    s{(on_arm do\s*\n\s*url ")[^"]*("\s*\n\s*sha256 ")[^"]*}{$1$ENV{SUITE_ARM_URL}$2$ENV{SUITE_ARM_SHA}};
    s{(on_intel do\s*\n\s*url ")[^"]*("\s*\n\s*sha256 ")[^"]*}{$1$ENV{SUITE_INTEL_URL}$2$ENV{SUITE_INTEL_SHA}};
    s{(\n  version ")[^"]*}{$1$ENV{SUITE_VERSION}};
  ' "$file"
  echo "    $file: $version"
}
# Set url, sha256 and version for a single-archive formula or cask.
set_single_archive() {
  file="$1" zip="$2" version="$3"
  SUITE_URL="https://github.com/$here_repo/releases/download/$suite/$zip" \
  SUITE_SHA="$(sha256 "$stage/$zip")" SUITE_VERSION="$version" perl -0pi -e '
    s{(\n  version ")[^"]*}{$1$ENV{SUITE_VERSION}};
    s{(\n  sha256 ")[^"]*}{$1$ENV{SUITE_SHA}};
    s{(\n  url ")[^"]*}{$1$ENV{SUITE_URL}};
  ' "$file"
  echo "    $file: $version"
}
if [ -z "$prerelease" ]; then
  set_formula Formula/onefite-go.rb onefite-go "$go_v"
  set_formula Formula/onefite-go-gui.rb onefite-go-gui "$gui_v"
  set_single_archive Casks/ofe-gui.rb "ofe-gui-app-$gui_v.zip" "$gui_v"
  if [ -n "$raku_macos" ]; then
    set_single_archive Formula/onefite-rakupp.rb "$raku_macos" "$raku_version"
  fi
else
  echo "    pre-release: Formula/ and Casks/ left at the last final suite"
fi

echo "==> Ready: $(echo $all | wc -w | tr -d ' ') files, SHA256SUMS and NOTES.md in $stage"
if [ -z "$publish" ] && [ -n "$prerelease" ]; then
  echo "    Check them, then rerun with --publish (no formulas to commit for a pre-release)."
  exit 0
fi
if [ -z "$publish" ]; then
  echo "    Check them, commit and push the formulas and the cask, then rerun with --publish:"
  echo "    git add Formula Casks && git commit -m \"Formulas: $suite\" && git push origin main"
  exit 0
fi

# The release tag must hold this suite's formulas: they have to be
# committed and on GitHub before the release is created at that commit.
git diff --quiet HEAD -- Formula Casks || {
  echo "Formula/ or Casks/ differs from the last commit: commit and push them first:" >&2
  echo "    git add Formula Casks && git commit -m \"Formulas: $suite\" && git push origin main" >&2
  exit 1
}
git fetch -q origin main
head="$(git rev-parse HEAD)"
[ "$head" = "$(git rev-parse origin/main)" ] || {
  echo "HEAD is not origin/main: push the formula commit (or pull) first" >&2
  exit 1
}

source scripts/check-release-tag.sh
check_release_tag origin "$suite" "$head" allow-missing

echo "==> Publishing $suite on $here_repo at $head"
# shellcheck disable=SC2086
if gh release view "$suite" -R "$here_repo" >/dev/null 2>&1; then
  (cd "$stage" && gh release upload "$suite" $all SHA256SUMS --clobber -R "$here_repo")
  # an earlier, interrupted run may have left it a draft (untagged): publish
  # it here, at this commit (--target is ignored once the tag exists)
  if [ -n "$prerelease" ]; then
    gh release edit "$suite" -R "$here_repo" --notes-file "$stage/NOTES.md" \
      --target "$head" --draft=false --prerelease --latest=false
  else
    gh release edit "$suite" -R "$here_repo" --notes-file "$stage/NOTES.md" \
      --target "$head" --draft=false --latest
  fi
else
  # shellcheck disable=SC2046
  (cd "$stage" && gh release create "$suite" $all SHA256SUMS -R "$here_repo" \
    --target "$head" --title "OneFit Engine suite ${suite#suite-}" --notes-file NOTES.md \
    $([ -n "$prerelease" ] && echo "--prerelease --latest=false"))
fi
tagged="$(gh api "repos/$here_repo/commits/$suite" --jq .sha)"
if [ "$tagged" = "$head" ]; then
  echo "==> Published; tag $suite = $head (with these formulas)."
else
  echo "==> Verification failed: tag $suite is $tagged, expected $head. Preserve the published tag and investigate." >&2
  exit 1
fi

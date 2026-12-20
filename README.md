<p align="center"><picture><source media="(prefers-color-scheme: dark)" srcset="assets/social-preview-dark.png"><img src="assets/social-preview.png" alt="OneFit Engine: OFE-Raku, OFE-Go, OFE-GUI, plot-go" width="640"></picture></p>

# OneFit Engine releases

**OneFit Engine (OFE)** is a scientific software suite for fitting user-defined
analytical models and systems of ordinary differential equations to experimental
data. It supports three fitting modes:

- **Individual** fits estimate a separate set of parameters for each dataset.
- **Global** fits estimate one set of parameters shared across datasets.
- **Hybrid** fits let you choose which parameters are shared and which vary by dataset.

**NMR and magnetic relaxation.** OFE includes dedicated models for nuclear
magnetic resonance (NMR) relaxation and nuclear magnetic relaxation dispersion
(NMRD), and it can read Stelar data formats. For example, a hybrid fit can
estimate shared rate constants from several NMR relaxation traces while allowing
each trace to have its own initial magnetization.

**Differential-equation models.** OFE’s built-in `NODE1` solver integrates
coupled ordinary differential equations during a fit. Applications include
reaction kinetics, coupled magnetic relaxation, and the COVID-19 modelling
carried out with Fitteia.

**Browser and command-line workflows.** OFE-GUI provides a browser interface
for defining models, setting parameter bounds, running fits, and inspecting
plots and results. It can use a local or remote fitting engine. Saved fits can
be reopened in the browser, rerun from the command line, or grouped into batches
that run independent jobs concurrently.

**AI-assisted workflows.** The optional natural-language pane turns a
researcher’s request into a structured fit or plot proposal for review and
confirmation. The embedded terminal can launch a configured AI assistant. Jobs
submitted through the assistant or API appear in the same history as jobs
started in the browser.

**OFE-Go**, **OFEpp**, and **OFE-Raku** provide command-line fitting engines.
**OFE-Plot** renders the Grace plots produced by the suite. Each release lists
the component versions and installation options.
[Download the latest suite release](https://github.com/fitteia/OneFit-Engine-Releases/releases/latest)

Created and maintained by Pedro Sebastião, with development assistance from Claude and Codex.
The earliest documented assistance dates to 16 August 2026 for Claude and 21 August 2026 for Codex.

## Related software

**DynaFit** and **COPASI** provide workflows for fitting dynamic models. Moving
a fit between modelling environments typically involves translating the model,
mapping measured columns to model outputs, and configuring parameter sharing
across experiments. **Fityk**, **OriginPro**, and **Igor Pro** offer interactive
curve fitting. For coupled ODE models, the setup depends on how each tool connects
numerical integration to fitting.

**SciPy** and **MATLAB** let researchers choose from a wide range of solvers and
optimizers. In a custom scripted workflow, the researcher typically connects
the solver to the optimizer, maps shared and dataset-specific parameters,
combines residuals, and handles saved configurations and batch execution. AI can
help write that code. OFE supplies these steps within its fitting workflow,
including review of structured AI proposals and a shared job history.

## Videos and release history

Videos (introduction, remote hosts, fits and batches):
[OneFit-Engine-Videos](https://github.com/fitteia/OneFit-Engine-Videos).
OFE-Raku, the reference engine, is installed from its own repository,
[OneFit-Engine](https://github.com/fitteia/OneFit-Engine); each release
names the OFE-Raku version it goes with.

Suite 0.6.4 (OFE-Go 0.6.4, OFE-Raku 1.1.4, OFE-GUI 0.6.3 unchanged): a saved
fit records each data block's MINUIT status (`fit-status`: whether MIGRAD
converged, the error matrix, MINOS), read from the engine's own work logs, so
programs such as OneNMRD can show it without reaching those files; fitted
numbers, fit methods and exit codes are unchanged. OFE-Go also saves parameter
limits as written (`1e-5`, not `1e-05`), as OFE-Raku does. Suite 0.6.3 made starting and
updating safe on Windows: **OFE-GUI (WSL)** says in a message why it cannot
start (no WSL, no Debian, systemd off, ...) instead of doing nothing;
**Update now** asks first, follows the update, starts OFE-GUI again and
says "Updated" or why it failed; the installer checks that every package
in WSL reached its new version and never hides a failure; and the GUI no
longer keeps saying "update available" after an update. Suite 0.6.2 gave
the GUI in WSL **Update now**. Suite 0.6.1 made the `.deb` update
command name the program by its full path. Suite 0.6.0 brought the updater: the
GUI shows a card in its bottom-right corner when a newer suite is out, the
`.deb` packages update with one command, and on Windows the About box has
**Update now**. OFE-Raku 1.1.3 (C v6.1.0) and plot-go 1.2.1 are unchanged.

## What each release holds

| File | For |
| --- | --- |
| `onefite-go_VERSION_amd64.deb`, `_arm64.deb` | OFE-Go on Debian, Ubuntu, Raspberry Pi OS and WSL |
| `onefite-go-gui_VERSION_amd64.deb`, `_arm64.deb` | OFE-GUI on the same systems |
| `onefite-go-VERSION-darwin-ARCH.tar.gz`, `onefite-go-gui-VERSION-darwin-ARCH.tar.gz` | macOS, installed by the Homebrew formulas in this repository |
| `onefite-gui-setup-VERSION.exe` | Windows installer: OFE-GUI, plot-go and, optionally, the whole suite in WSL |
| `onefite-gui-VERSION-OS-ARCH.zip` | OFE-GUI on its own, for Linux, macOS and Windows |
| `plot-go-VERSION-OS-ARCH.zip` | plot-go on its own, for Linux, macOS and Windows |
| `SHA256SUMS` | the checksums of all of them |

`amd64` is Intel and AMD; `arm64` is Apple Silicon, Raspberry Pi and other
ARM machines. Each zip holds the program with its licences.

## Linux (Debian, Ubuntu, Raspberry Pi OS) and WSL

Download the two `.deb` files for your machine (`dpkg --print-architecture`
says which), then:

```sh
sudo apt install ./onefite-go_0.6.4_arm64.deb ./onefite-go-gui_0.6.3_arm64.deb
onefite doctor
```

The OFE-Go package builds the fitting engine (C and Fortran) on your machine
while it installs, from the engine sources it carries, so it needs a few
minutes and installs the compilers it uses. The GUI package then runs the
GUI as a service: open <http://127.0.0.1:8143> in a browser. On the first
install the service runs as the `ofe` account if there is one, else as
you, in your `~/public_html` (created if missing), and starts with the
machine. On WSL the service needs systemd; if it is off, the install says
how to turn it on. `onefite-gui` also starts the GUI by hand, once the
service is stopped (`sudo systemctl stop onefite-gui`): both use port 8143.

On Windows, the installer below does this for you; by hand, install Debian
or Ubuntu in WSL (`wsl --install -d Debian` in PowerShell) and use these
packages inside it.

## macOS (Homebrew)

```sh
brew tap fitteia/ofe https://github.com/fitteia/OneFit-Engine-Releases
brew trust fitteia/ofe
brew install fitteia/ofe/onefite-go fitteia/ofe/onefite-go-gui
```

The formulas install the prebuilt programs for Apple Silicon or Intel and
then build the fitting engine on your Mac (Homebrew's `gcc` provides the
Fortran compiler). Follow what `brew info fitteia/ofe/onefite-go` says
about `OFE_PATH`, then check with `onefite doctor`. `brew upgrade` moves to
the next suite release.

## Windows

Run `onefite-gui-setup-VERSION.exe`. Windows may warn that it is from an
unknown publisher (the installer is not signed yet): **More info**, then
**Run anyway**. The full install (the default) has:

- **OFE-GUI and plot-go** on Windows, in the Start menu.
- **The whole suite in WSL**, the part that fits:
  - The installer turns WSL on if it is off; that may need one restart, and
    the install then goes on at the next sign-in.
  - It installs Debian if it is missing. Debian asks once for a user name and
    password; `ofe` is a good name.
  - It installs this release's OFE-Go and OFE-GUI packages there. They are
    checked against `SHA256SUMS`, and OFE-Go builds the engine, which takes a
    few minutes.
  - A page asks for the GUI's settings, such as the embedded terminal (on by
    default), the port and an Ollama model. It writes only what you change
    there.

Then open **OFE-GUI (WSL)** from the Start menu: it starts the GUI in Debian
and opens <http://127.0.0.1:8143>. **Update the suite in WSL** installs the
latest release there again. Uninstalling removes the Windows programs only;
Debian and everything in it stay.

The Windows OFE-GUI on its own (the "OFE-GUI and plot-go only" choice) has no
engine. It fits on another machine: give that machine's GUI in the form's
"Remote onefite-gui" field, for example `http://127.0.0.1:8143` for the one
in WSL.

## Updating

From suite 0.6.0 on, OFE-GUI shows a card in its bottom-right corner when a
newer suite is published here, with what to type:

- Linux and WSL (the `.deb` packages): `sudo /opt/onefite-go/bin/onefite
  update` (or `sudo /opt/onefite-go/bin/onefite-gui -update`; the full path
  because sudo's `PATH` may leave `/usr/local/bin` out). It installs the new OFE-Go and OFE-GUI packages
  together, checked against `SHA256SUMS`, keeping your
  `/etc/default/onefite-gui`.
- Windows: **Update now** in OFE-GUI's About box (click the logo) runs the new
  installer, which also updates the suite in WSL. From suite 0.6.2 on the
  GUI in WSL (Start menu > **OFE-GUI (WSL)**) has it too.
- macOS: `brew update && brew upgrade onefite-go onefite-go-gui`.

`onefite update --check` only says whether there is one. `--pre`
(`-update-pre` for the GUI, or `OFE_UPDATE_CHANNEL=pre`) includes the
pre-release suites.

## The zips: OFE-GUI or plot-go on their own

Unzip, and put the program on your PATH. On macOS, a program downloaded
with a browser is quarantined; allow it once with:

```sh
xattr -d com.apple.quarantine onefite-gui
```

OFE-GUI needs OFE-Go to fit. On a machine without it (Windows, for
example), the GUI can run its fits on another machine that has it, over
SSH: see the "remote hosts" video.

## Checking a download

```sh
sha256sum -c --ignore-missing SHA256SUMS
```

(`shasum -a 256 -c --ignore-missing SHA256SUMS` on macOS.)

## Source code and licences

All of the suite is distributed under the Artistic License 2.0 (see
[LICENSE](LICENSE)); every package and zip carries its licence and the
licences of the components it contains.

**Commercial licence (OFE-Go and OFE-GUI).** A separate commercial
licence for OFE-Go and OFE-GUI is in preparation (dual licensing); to be
told when it is available, write to pj.sebastiao@gmail.com. The downloads here
are provided under the Artistic License 2.0, and third-party components
keep their own licences; the NOTICE in each package has the details.

- plot-go: [OneFit-Engine-plot](https://github.com/fitteia/OneFit-Engine-plot), public.
- OFE-Raku, the reference engine: [OneFit-Engine](https://github.com/fitteia/OneFit-Engine), public.
- The engine libraries the OFE-Go packages build:
  [OneFit-Engine-C](https://github.com/fitteia/OneFit-Engine-C),
  [OneFit-Engine-minuit](https://github.com/fitteia/OneFit-Engine-minuit) and
  [OneFit-Engine-ext-florence](https://github.com/fitteia/OneFit-Engine-ext-florence), public.
- **OFE-Go and OFE-GUI: the complete source of every release published here
  is available on request.** Write to pj.sebastiao@gmail.com, naming the
  release (for example `suite-0.6.4`).

## Making a release (maintainers)

```sh
scripts/make-suite-release.sh suite-0.6.4 v0.6.4 v0.6.3 v1.2.1 1.1.4
git add Formula && git commit -m "Formulas: suite-0.6.4" && git push origin main
scripts/make-suite-release.sh --publish suite-0.6.4 v0.6.4 v0.6.3 v1.2.1 1.1.4
```

The arguments are the suite tag, then the OFE-Go, OFE-GUI, plot-go and
OFE-Raku versions. The script gathers the files from the components' own
releases into `build/SUITE/` (`gh` must have access to the private ones),
checks every file against the digest GitHub records for it, writes
`SHA256SUMS` and the release notes, and points the formulas at the new
archives. Once the formulas are committed and pushed, `--publish` creates
the release with its tag at that commit, so the tag holds the suite's
formulas.

A pre-release suite (a tag with a `-`, such as `suite-0.6.0-pre1`, from
component pre-release tags like `v0.6.0-pre1`) is published as a GitHub
pre-release: it is never "latest", the formulas are not changed, and only
`onefite update --pre` / `onefite-gui -update-pre` offer it.

Release tag and publication safeguards can be checked without network access
or publishing using core Perl and Git:

```sh
prove -v scripts/test-release.t
```

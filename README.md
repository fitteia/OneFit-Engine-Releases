<p align="center"><picture><source media="(prefers-color-scheme: dark)" srcset="assets/social-preview-dark.png"><img src="assets/social-preview.png" alt="OneFit Engine: OFE-Raku, OFE-Go, OFE-GUI, OFE-Plot" width="640"></picture></p>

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
OFE-Raku, the reference engine, comes as a Debian package in each suite
since 0.9.4 and as a Homebrew formula for Apple Silicon Macs since 0.9.5,
or is installed from source from its own repository,
[OneFit-Engine](https://github.com/fitteia/OneFit-Engine); each release
names the OFE-Raku version it goes with.

Suite 0.9.21 (OFE-Go 0.9.6, OFE-GUI 0.9.21, OFE-Raku/OFEpp 1.3.10, OFE-Plot
1.2.2) brings OFE-C 6.1.3 to every engine: its `pcop` is pcop 2, which reads
saved fits and several files at once, draws with OFE-Plot (`pcop -p`) and
never loses an existing file (a failed write stops with status 1 and leaves
the earlier output as it was); the original stays installed as `pcop-orig`.
OFE-Plot 1.2.2 keeps the x tick labels of bare-data plots apart and gives
each set its own colour.

Suite 0.9.20 corrects OFE-GUI 0.9.20's Workspace editors: the parameter
table, the files on disk and the open panes stay in step, unsaved edits are
kept and named, and Fit no longer refuses models the engines accept (a model
on several lines, starting values such as `.5`, reversed limits). OFE-Go
0.9.5 and OFEpp 1.3.9 complete the built-in `|1exp|` model, whose formula
lacked a closing parenthesis, and OFEpp now also reads `.5`. `onefite update`
covers an installed OFEpp package. Windows setup leaves OFEpp out on a WSL
Debian older than 13, which cannot run it, and installs the rest. On native
Windows, two OFE-GUI windows no longer overwrite each other's fit history,
and files moved aside for a new fit are all kept.

Suite 0.9.19 adds dockable Model, Data, and JSON editors in OFE-GUI 0.9.16.
The panes can follow the selected job or stay pinned to a reference job.
Save and switch named workspace layouts in Settings independently of fits
and batches. OFE-Go 0.9.4 and OFEpp 1.3.8 can run `test parity` against
each other without an OFE-Raku installation.

Suite 0.9.18 adds a **Fitting engine** selector to OFE-GUI 0.9.15.
Choose an installed OFE-Go, OFEpp or OFE-Raku engine, or enter a custom
executable. OFEpp 1.3.7 adds a standalone linear fit check to `ofepp test`.

Suite 0.9.17 adds model syntax suggestions and bounds checking in OFE-GUI
0.9.14. OFEpp 1.3.6 runs the CLI, GUI and web parity checks in one stream
and checks that its web service uses a separate port on WSL 1.

Suite 0.9.16 adds **Apply model to all jobs…** in OFE-GUI 0.9.13.
The action saves a batch whose jobs share the selected model, starting
values, limits and Free/Fix choices and retain their own data. Windows
setup and updates of the full Debian WSL suite include OFEpp 1.3.5.
OFE-GUI also updates installed OFEpp packages on Debian and Homebrew.

Suite 0.9.15 includes OFE-Rakupp 1.3.5 (`ofepp`). Shared parity fits
run concurrently and report each engine's elapsed time on one line.
The bundled C engine keeps the parent process's function pointer table
during parallel MIXED fits. The executable is built with the pinned
[Fitteia Rakupp compiler fork](https://github.com/fitteia/rakupp/tree/60fe31b7e904a27397879da781527033e890f098).

Suite 0.9.13 includes OFE-Rakupp 1.3.3 (`ofepp`) as a standalone
native executable for Debian amd64 and arm64 and Apple Silicon macOS.
The packages are built with the pinned [Fitteia Rakupp compiler fork](https://github.com/fitteia/rakupp/tree/865d71239970e586319433de315b11ead56f19ea).
They include the Raku runtime and load embedded modules as needed.
The suite also includes OFE-Go 0.9.3, OFE-GUI 0.9.12 and OFE-Plot 1.2.1.

Suite 0.9.12 includes OFE-GUI 0.9.12. Editing a value, bound, or Free/Fix
setting in the Parameters table saves it to the selected single job's
JSON when you commit the edit. The suite also includes OFE-Go 0.9.3,
OFE-Plot 1.2.1, and OFE-Rakupp 1.3.2 (`ofepp`).

Suite 0.9.11 includes OFE-GUI 0.9.11. In **Choose figure…**, turn on
**Include subfolders** to see saved figures below the current folder,
grouped by relative path. Click a folder heading to go there or choose
a figure directly. OFE-Exponents adds **Unselect all** to hide all curves
while keeping the fits available for re-selection. The suite also includes
OFE-Go 0.9.3, OFE-Plot 1.2.1, and OFE-Rakupp 1.3.2 (`ofepp`).

Suite 0.9.10 includes OFE-GUI 0.9.10. In OFE-Figures, **Choose figure…**
opens the same folder browser used when choosing exponent files. You can
browse subfolders, search for a figure, or select a folder for new figures.
Homebrew also installs `ofego` as a short name for `onefite-go`.
The suite includes OFE-Go 0.9.3, OFE-Plot 1.2.1, and OFE-Rakupp 1.3.2 (`ofepp`).

Suite 0.9.9 includes OFE-GUI 0.9.9. In OFE-Figures, **Browse figures…**
opens the current folder and lets you navigate through subfolders to find
saved figures. Use **Use this folder** to choose where to save new figures.
The suite also includes OFE-Go 0.9.3, OFE-Plot 1.2.1, and OFE-Raku 1.3.2.

Suite 0.9.8 (OFE-Raku 1.3.2, OFE-Go 0.9.3; OFE-GUI 0.9.7 and OFE-Plot
1.2.1 as before): `onefite-raku test parity` runs the same fits through
OFE-Raku, OFE-Rakupp and OFE-Go and compares the results (`onefite-rakupp
test parity` and `onefite-go test parity` start the same comparison; it
needs OFE-Raku installed from source). `ofepp` is a short name of
`onefite-rakupp`, and `ofe` of an OFE-Raku installed from source.
Upgrading OFE-Raku from source no longer stops at an SSH key or on a long
process list, and works on machines without systemd, such as a Mac.
`onefite-rakupp` names a data file that does not exist instead of printing
its usage.

Suite 0.9.7 (OFE-GUI 0.9.7; OFE-Go 0.9.2, OFE-Raku 1.3.1 and OFE-Plot
1.2.1 as before): **Save as…** can save one data block of a fit as a fit
file of its own, with that block's data, parameters, results and graph
settings (**Data blocks**, for a selected fit whose data have several).

Suite 0.9.6 (OFE-GUI 0.9.6; OFE-Go 0.9.2, OFE-Raku 1.3.1 and OFE-Plot
1.2.1 as before): with **Remove outliers** set, the fit notice says when a
Hybrid or Global fit does not remove them (neither engine does in fits
with shared parameters), and the Plots pane shows each block's plot of
all points next to its plot without the outliers (1, 1ro, 2, 2ro, ...).

Suite 0.9.5 (OFE-Raku 1.3.1, OFE-GUI 0.9.3, OFE-Go 0.9.2 and OFE-Plot
1.2.1 as before) adds OFE-Raku for Apple Silicon Macs with macOS 15 or
later: `brew install fitteia/ofe/onefite-rakupp` (see
[macOS](#macos-homebrew)). Like the Debian package, it builds the fitting
engine while it installs.

Suite 0.9.4 (OFE-Raku 1.3.1; OFE-GUI 0.9.3, OFE-Go 0.9.2 and OFE-Plot
1.2.1 as before) adds OFE-Raku as a Debian package for amd64 and arm64,
`onefite-rakupp` (see [OFE-Raku on Linux](#ofe-raku-on-linux-debian-package)).
OFE-Raku 1.3.0 and 1.3.1 changed its web service: it now listens on
`127.0.0.1` (this machine only) unless asked for a public address with
`--allow-public`, and an upgrade keeps the address and port of the
service it replaces.

Suite 0.9.3 (OFE-GUI 0.9.3, OFE-Go 0.9.2, OFE-Raku 1.2.2, OFE-Plot 1.2.1)
limits each Inverse Laplace block to relaxation times within half a
decade of its own measured times, so a block measured from 1 ms no longer
gets weight at 10 µs because another block on the shared grid started
earlier; the stack's first profile sits above the X axis, and
"# TITLE=text" titles are repaired like "# TITLE text". In OFE-GUI,
Figures lists the figures of every folder below the work folder, grouped
by folder with a filter, and saves a new figure in the folder shown.

Suite 0.9.2 (OFE-GUI 0.9.2, OFE-Go 0.9.1, OFE-Raku 1.2.1, OFE-Plot 1.2.1)
makes the fit mode do what the GUI shows, with no flags added behind it:
Auto keeps a saved fit's own type, an explicit mode overrides it and says
so in a notice, and a batch fit's name carries its mode once. **Save as…**
asks whether saved fits keep the type they ran or the one of their input.
In OFE-GUI, the Exponents tool picks fits by folder, with a filter; the
UPEN constants show in Inverse Laplace with their defaults; results that
an agent runs from the terminal load in the page reliably; the Parameters
table grows to show new parameters; and options you set stand out more in
the light theme.

Suite 0.9.1 (OFE-GUI 0.9.1, OFE-Go 0.9.0, OFE-Raku 1.2.0, OFE-Plot 1.2.1)
adds the **Inverse Laplace** tool: relaxation-time distributions with fixed
or uniform-penalty (UPEN) smoothing, stacked profiles and recovery data,
drawn like the fits. **Save as…** now saves a whole batch as JSON, SAV or
one Excel workbook (a sheet per fit); a saved batch ZIP reopens as a batch.
Both engines repair data-file metadata instead of failing: commas in
`# DATA`, `# TAG`, `# XAXIS` and `# YAXIS` lines are removed, an unquoted
`# TITLE` is quoted and placed inside its data, and a saved fit's DATA
names follow its `T`; each repair is noted in the output, and the data
file itself is left as it is. A model using an undeclared variable stops
before compiling, with the variable's name.

Suite 0.8.24 (OFE-GUI 0.8.24, OFE-Go 0.8.5, OFE-Raku 1.1.10,
OFE-Plot 1.2.1) adds **Save batch as…** to the Fits bar. It saves the batch
as a named Jobs file and copies completed results so you can refit them
after the original batch folder is removed. A failed fit keeps the model
and data paths recorded when the batch ran. If a Scratch run is replaced
while you are saving, the GUI rejects the save, including retries from
the Jobs editor. Other Jobs files can keep using earlier saved copies.

Suite 0.8.23 (OFE-GUI 0.8.23, OFE-Go 0.8.5, OFE-Raku 1.1.10,
OFE-Plot 1.2.1) updates **Save as…** with a wider filename field, room for
the extension and batch scope, and a bottom-right resize handle. The
fields reflow as the window narrows, and the dialog follows the
selected theme. If a Scratch batch is replaced or deleted, an older tab
clears its results. Result reads and refits check the run that produced
the files. A manually started GUI on Linux or macOS
can restart into an installed update after active fits and transfers
finish. Pages with unsaved edits prompt before reloading. On supported
installations, **About → Update now** can send the update command
to the embedded terminal after confirmation. Short toolbar labels
show their full text on hover without shifting other buttons.

Suite 0.8.21 (OFE-GUI 0.8.21; OFE-Go 0.8.5, OFE-Raku 1.1.10 and OFE-Plot
1.2.1 as before): a batch (several fits, or Split jobs) can run as
**Scratch**, chosen next to **Jobs** or **Split jobs**. A Scratch batch
always uses one folder, `batch-scratch/`, in the work folder, and replaces
the previous Scratch result only when every fit of the new batch succeeds;
History marks older Scratch runs as replaced. **New batch** keeps a
separate `batch-YYYYmmdd-HHMMSS/` folder for each run, as before. For a
finished batch, **Save as…** offers **All fits**: one ZIP with every
saved result as `.json`, `.sav` or `.xlsx`.

Suite 0.8.20 (OFE-GUI 0.8.20; OFE-Go 0.8.5, OFE-Raku 1.1.10 and OFE-Plot
1.2.1 as before): the top bar's Exponents button moved into a new
**Tools ▾** menu, as **Tools → NMR → Exponents**; a toolbar order you saved
keeps Tools where Exponents was. The menu stays under its button when the
page scrolls.

Suite 0.8.19 (OFE-GUI 0.8.19; OFE-Go 0.8.5, OFE-Raku 1.1.10 and OFE-Plot
1.2.1 as before): the Windows installer's repair of a half-updated Debian
never removes another package any more - when Debian has a broken package
of its own, it stops and says how to look at it and fix it first (0.8.18
could remove such a package). In Exponents, P(p) shows each fit's median,
mean and peaks as lines, each with its own box; the table gives the peaks'
p and frequency (the maxima of P(p), from the fitted curve, whatever the
bin width), and a drag on P(p) shades the range it selects. Figure… waits
for a running Recalculate and draws only fits calculated with the same
settings. The Windows-only GUI's Terminal now says that the terminal is in
OFE-GUI (WSL).

Suite 0.8.18 (OFE-GUI 0.8.18; OFE-Go 0.8.5, OFE-Raku 1.1.10 and OFE-Plot
1.2.1 as before; suite 0.8.17 was skipped): the results' download button
is now **Save as… ▾** (a diskette). In Edge and Chrome it opens the
system's Save dialog, to choose the name and the folder of the .json, .sav
or .xlsx; other browsers ask for the name. In Exponents every plot zooms by
dragging: Shift+drag on the profile, p(f) and Δp(f) sets their frequency
range, and a drag on P(p) or F(p) sets the p-range both show (double-click
or Reset: all of it). On WSL 1, running the Windows installer again now
also repairs a Debian left half updated by an earlier run.

Suite 0.8.16 (OFE-GUI 0.8.16; OFE-Go 0.8.5, OFE-Raku 1.1.10 and OFE-Plot
1.2.1 as before): the Windows installer supports WSL 1, for PCs and virtual
machines without virtualization. It picks WSL 1 by itself when WSL 2 cannot
run, or on request (a box on its settings page), and starts the GUI in
Debian without systemd. It now asks for Debian's first user itself, and on
WSL 1 it keeps Debian's own updates (dbus, systemd) from failing.

Suite 0.8.15 (OFE-GUI 0.8.15, OFE-Go 0.8.5; OFE-Raku 1.1.10 and OFE-Plot
1.2.1 as before): Exponents runs its draws and band steps in parallel
(about three times faster), and two runs on the same fit folder no longer
mix their files. The GUI's Exponents tab shows a running timer, sets the
plot's x range with Shift+drag (double-click resets it), and takes block
labels only from the fit's own saved results, so a stale copy can no
longer shift them; refreshes are faster. Homebrew links survive upgrades.

Suite 0.8.14 (OFE-GUI 0.8.14, OFE-Go 0.8.4, OFE-Raku 1.1.10; OFE-Plot
1.2.1 as before): refitting a saved fit no longer adds a value to each
block's `# DATA` line (the extra `dum_N`/`T_N` columns that grew by one per
refit), in both engines. A new OFE-GUI install opens with a ready layout
and fitteia's example (`fitteia-example.dat` and the model
`y(x,a,b,c)=a\+b*x\+c*pow(x,2.0)`). Parameter-table edits go into the fit
itself and never into Extra arguments; an alias name in the model field
becomes its expression; the Exponents Add list shows each fit's blocks as
before 0.8.13.

Suite 0.8.13 (OFE-GUI 0.8.12; OFE-Go 0.8.3, OFE-Raku 1.1.9 and OFE-Plot
1.2.1 as before): the GUI's Exponents tab labels each block by its TAG
(from the fit results), so the figures' legends name the sample or
condition instead of the folder and block number; Add fits and the CSV and
JSON exports show each block's TAG and DATA values.

Suite 0.8.12 (OFE-GUI 0.8.11; OFE-Go 0.8.3, OFE-Raku 1.1.9 and OFE-Plot
1.2.1 as before): the GUI's terminal reads the account's login files, so
programs in the account's own folders (`~/.local/bin`) are found when the
GUI runs as a service. On Windows the installer links Windows' sbx as the
WSL account's `sbx`, so the terminal's Claude/Codex buttons run the agents
in that sandbox; and `onefite-gui.exe` opened by hand shows why it could
not start, and offers OFE-GUI (WSL) when the WSL part is installed.

Suite 0.8.11 (OFE-Raku 1.1.9; OFE-Go 0.8.3, OFE-GUI 0.8.10 and OFE-Plot
1.2.1 as before): the OFE-Raku 1.1.8 tag also carried files of a built
checkout (compiled libraries and caches); 1.1.9 is the same code without
them, and `./INSTALL --test` runs the tests again on macOS, Docker and
WSL.

Suite 0.8.10 (OFE-GUI 0.8.10; OFE-Go 0.8.3, OFE-Raku 1.1.8 and OFE-Plot
1.2.1 as before): OFE-GUI answers OFE-Raku's web-service `POST /fit` with
the same fields and answers, so a client written for `onefite
start-web-engine` works against the GUI by changing only the port (the
run shows in the GUI's History and page); and the Windows app, opened
while an OFE-GUI already serves its address (the WSL GUI on 8143), opens
that one instead of closing.

Suite 0.8.9 (OFE-Go 0.8.3, OFE-GUI 0.8.9, OFE-Raku 1.1.8; OFE-Plot 1.2.1
as before): `--remove-outliers` keeps each remaining point's own error in
the refit - supplied errors such as 10% of y stay proportional, and only
one common factor per block rescales them so that chi-square is close to
the degrees of freedom (both engines used to give every kept point the
same error) - and `--ro=0` is the same fit as without it. In OFE-GUI, a
batch of saved fits continues each fit from its own result, fixing a
parameter at a value outside its bounds drops them, the Fits bar follows
each fit's completion live (0.8.8), and the Help says so (0.8.9).

Suite 0.8.7 (OFE-GUI 0.8.7; OFE-Go 0.8.2, OFE-Raku 1.1.7 and OFE-Plot
1.2.1 as before): fit names - a name proposed from the input follows the
next file you pick, a typed one stays, **Numbered** writes `NAME-2`,
`NAME-3` ..., and a **Plot** draws into `NAME-plot/` beside the fit - and
History's **All runs** with readable rows, search, filters and a chi2
summary.

Suite 0.8.6 (OFE-GUI 0.8.6; OFE-Go 0.8.2, OFE-Raku 1.1.7 and OFE-Plot
1.2.1 as before): Figures can delete a figure (**Delete…**: its files move
to `figures/.trash/`, with **Undo** right after), and the Exponents page's
**Figure…** asks for one name and lists the figures it writes from it.

Suite 0.8.5 (OFE-GUI 0.8.5; OFE-Go 0.8.2, OFE-Raku 1.1.7 and OFE-Plot
1.2.1 as before): the Exponents plots are drawn on a white plot area in
every theme, as the main window's Plots pane, so they no longer lose
contrast against the page in the light, dark or dim themes.

Suite 0.8.4 (OFE-Go 0.8.2, OFE-GUI 0.8.4; OFE-Raku 1.1.7 and OFE-Plot
1.2.1 as before): comparing two blocks of one fit (a global fit, sharing
its parameters) now uses the right uncertainty - `onefite compare` takes
the band of the difference from the paired covariance draws instead of
combining the two bands as if independent, which can matter a lot (on a
test fit the band halved). On the Exponents page the model is drawn
fainter outside each block's measured frequency range, where it is
extrapolated (figures: a paler, thinner line), and the difference plot
says which band it shows.

Suite 0.8.3 (OFE-GUI 0.8.3; OFE-Go 0.8.1, OFE-Raku 1.1.7 and OFE-Plot
1.2.1 as before): the Scaling page is now Exponents - Relaxation Dispersion
Exponent Spectroscopy (RDES) - and the GUI keeps its setup, so an AI agent
in the terminal works on the same analysis: ask it to add fits, change the
window or recalculate, and your open tab follows ("Exponents updated from
the terminal"). A Size slider sizes all the plots at once, and the
simultaneous band is now the dotted "whole-curve band", explained against
the shaded pointwise band. Old links, saved setups and toolbar orders
carry over.

Suite 0.8.2 (OFE-Go 0.8.1, OFE-GUI 0.8.2; OFE-Raku 1.1.7 and OFE-Plot
1.2.1 as before): an AI agent started in OFE-GUI's terminal now learns the
whole suite - what each part does, where its manual is, and how to use
the effective exponent and the Scaling page through the GUI - and the
guide files the GUI wrote follow each update (every start rewrites them;
your own AGENTS.md is never touched). The Help pages describe the
exponent and Scaling, and `onefite --help` lists `onefite exponent
--samples`.

Suite 0.8.1 (OFE-GUI 0.8.1; OFE-Go 0.8.0, OFE-Raku 1.1.7 and OFE-Plot
1.2.1 as before): in JSON/SAV mode the model editor lists the library
functions and aliases (a function is joined to the model with its new
parameters, an alias replaces it); the Scaling window gets a splitter
between its plot columns to widen the Comparison table, and an info icon
on every plot and table row with the theory behind it and references.

Suite 0.8.0 (OFE-Go 0.8.0, OFE-GUI 0.8.0; OFE-Raku 1.1.7 and OFE-Plot
1.2.1 as before): comparing the effective exponent of several fits, with
uncertainties. `onefite compare` puts exponent analyses against a chosen
reference: the difference of p(f) with its combined band, the Wasserstein,
Kolmogorov-Smirnov and Jensen-Shannon distances of the distributions of p,
and the differences of median, spread and interval fractions. `onefite
exponent --samples=N` (`fit --exponent-samples`) draws parameter sets from
MINUIT's covariance, without refitting, for p's spread, a simultaneous band
over the whole curve and the uncertainty of every number, including those
of the comparison. OFE-GUI's Scaling window has a reference star on each
fit, a Δp(f) panel, a Comparison table and an Uncertainty setting, and
writes the difference as a figure too.

Suite 0.7.0 (OFE-Go 0.7.0, OFE-Raku 1.1.7, OFE-GUI 0.7.0): the effective
exponent p = -d ln R/d ln f of a fitted relaxation profile. OFE-Go draws
p(f) at the fitted curve's points (`fit --exponent-plot`, or `onefite
exponent` on a fit's folder), with the data's own p as points, p of chosen
parts of the model (`--exponent-parts=3;1,2`), an uncertainty band from
MINUIT's covariance (with `--reduced-chi2`; OFE-C v6.1.1 now writes it as
`fit.cov`), and the distribution of p over a window (median, quantiles,
fractions per interval, cumulative fraction), all of it also in
`exponent-N.json`. OFE-GUI has an "exponent p" checkbox, the p plots in
Plots, and a Scaling window that compares p(f), the profile and the
distribution of several fits or models over one window and writes the
comparison as Figures. OFE-Raku pins OFE-C v6.1.1 too, and now refuses a
start or fixed value written after a parameter's limits (`a[0<10]:1`; write
`a:1[0<10]`), as OFE-Go already did.
Suite 0.6.7 (OFE-Go 0.6.7, OFE-Raku 1.1.6, OFE-GUI 0.6.7): with `--fit-if`
the results count only the rows actually fitted (Npts, ndf, and each data
set's own removed outliers), removing outliers never brings back or repeats
rows, and the plotted errors are scaled by sqrt(chi2/(N-p)). A fit with no
degrees of freedom left (N <= p) or a perfect fit (chi2 = 0) keeps its
errors as fitted and as supplied, with a warning, instead of NaN or Inf; a
perfect fit's chi2 now shows 0. With `--remove-outliers`, OFE-Go's first plot
(before pruning) has the chi2 ~ ndf error bars too, as OFE-Raku's. A remote saved fit takes Fit-if/Plot-if
too. OFE-Raku's INSTALL installs its Raku modules system-wide when it
installs there (its tests failed if they were only in the user's home).
Suite 0.6.6 (OFE-Go 0.6.5, OFE-Raku 1.1.5, OFE-GUI 0.6.6): `--fit-if` and
`--plot-if` take functions again (`log`, `log10`, `sqrt`, `exp`, `sin`, `cos`,
`atan2`, `int`, `abs`), the step after the condition is 1 when left out, a
plain column file gets the condition too, and re-fitting a saved .json/.sav
takes it, optionally for some blocks only (`'#1-#3:c1<5'`); in OFE-GUI the
Fit-if and Plot-if fields are under Data quality controls, for both kinds of
fit. On a Mac, **OFE-GUI.app** (`brew install --cask fitteia/ofe/ofe-gui`)
starts OFE-GUI from an icon, locally or on a server over SSH, from profiles.
Suite 0.6.4: a saved fit records each data block's MINUIT status (`fit-status`: whether MIGRAD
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
**Update now**. OFE-Raku 1.1.3 (C v6.1.0) and OFE-Plot 1.2.1 are unchanged.

## What each release holds

| File | For |
| --- | --- |
| `onefite-go_VERSION_amd64.deb`, `_arm64.deb` | OFE-Go on Debian, Ubuntu, Raspberry Pi OS and WSL |
| `onefite-go-gui_VERSION_amd64.deb`, `_arm64.deb` | OFE-GUI on the same systems |
| `onefite-rakupp_VERSION_amd64.deb`, `_arm64.deb` | OFE-Raku, the reference engine, on Debian 13 and newer |
| `onefite-rakupp-VERSION-darwin-arm64.tar.gz` | OFE-Raku on Apple Silicon with macOS 15 or later |
| `onefite-go-VERSION-darwin-ARCH.tar.gz`, `onefite-go-gui-VERSION-darwin-ARCH.tar.gz` | macOS, installed by the Homebrew formulas in this repository |
| `onefite-gui-setup-VERSION.exe` | Windows installer: OFE-GUI, OFE-Plot and, optionally, the whole suite in WSL |
| `onefite-gui-VERSION-OS-ARCH.zip` | OFE-GUI on its own, for Linux, macOS and Windows |
| `plot-go-VERSION-OS-ARCH.zip` | OFE-Plot (`plot-go`) on its own, for Linux, macOS and Windows |
| `SHA256SUMS` | the checksums of all of them |

`amd64` is Intel and AMD; `arm64` is Apple Silicon, Raspberry Pi and other
ARM machines. Each zip holds the program with its licences.

## Linux (Debian, Ubuntu, Raspberry Pi OS) and WSL

Download the two `.deb` files for your machine (`dpkg --print-architecture`
says which), then:

```sh
sudo apt install ./onefite-go_0.9.6_arm64.deb ./onefite-go-gui_0.9.21_arm64.deb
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

## OFE-Raku on Linux (Debian package)

OFE-Raku, the reference engine, comes as its own package, `onefite-rakupp`,
built and tested on Debian 13 for amd64 and arm64:

```sh
sudo apt install ./onefite-rakupp_1.3.10_arm64.deb
onefite-rakupp doctor
```

Like OFE-Go's, the package builds the fitting engine while it installs, in
its own folder, `/opt/onefite-rakupp`. Its commands are `onefite-rakupp`,
`ofepp` (the same, shorter) and `onefite-raku++`, so it installs next to OFE-Go and OFE-GUI. Its web
service, `onefite-rakupp.service`, listens on `127.0.0.1:8142`; its
settings are in `/etc/default/onefite-rakupp`, which upgrades keep. An
OFE-Raku installed from source also uses port 8142: on a machine that has
both, change the port of one of them. Installing from source is described
in [OneFit-Engine](https://github.com/fitteia/OneFit-Engine).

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

To install OFE-Raku on Apple Silicon with macOS 15 or later, use the
same tap:

```sh
brew install fitteia/ofe/onefite-rakupp
brew test fitteia/ofe/onefite-rakupp
```

For a start icon in Applications, add the OFE-GUI app:

```sh
brew install --cask fitteia/ofe/ofe-gui
```

A click on **OFE-GUI** opens a Terminal window that runs `onefite-gui`. To
stop it, close the window or press Ctrl+C. If OFE-GUI is already running,
the click only opens it in the browser. The app is not signed yet, so macOS
blocks the first open. On macOS 15 and later, go to **System Settings >
Privacy & Security > Open Anyway**. On earlier versions, Control-click the
app and choose **Open**.

Each way of starting OFE-GUI is a profile: a file of `onefite-gui` flags
in `~/Library/Application Support/OFE-GUI/profiles/`, named `NAME.args`.
The first click makes `Local.args`, which runs OFE-GUI on your Mac. Each
line of a profile can be `-flag`, `-flag=value` or `-flag value`. For
example, `My server.args` runs OFE-GUI on an SSH server:

```
--ssh ofe@server
--addr 127.0.0.1:8145
--remote-gui /opt/onefite-go/bin/onefite-gui
--remote-dir /home/ofe/public_html
--onefite /opt/onefite-go/bin/onefite
--ofe-path /opt/onefite-go
--enable-terminal
```

With more than one profile, a click lists them with their addresses, and
the profile you started last is already selected, so Return starts it
again. A profile that is already running is marked, and choosing it only
opens the browser. Give each profile its own `--addr` so they can run at
the same time. **Edit profiles…** in the list opens the folder.

## Windows

Run `onefite-gui-setup-VERSION.exe`. Windows may warn that it is from an
unknown publisher (the installer is not signed yet): **More info**, then
**Run anyway**. The full install (the default) has:

- **OFE-GUI and OFE-Plot** on Windows, in the Start menu.
- **The whole suite in WSL**, the part that fits:
  - The installer turns WSL on if it is off; that may need one restart, and
    the install then goes on at the next sign-in.
  - It installs Debian if it is missing. Debian asks once for a user name and
    password; `ofe` is a good name.
  - It installs the suite's OFE-Go, OFE-GUI and OFEpp packages in Debian 13
    or later. It checks them against `SHA256SUMS` before APT installs them.
    OFE-Go and OFEpp build their fitting libraries on install.
  - A page asks for the GUI's settings, such as the embedded terminal (on by
    default), the port and an Ollama model. It writes only what you change
    there.

Then open **OFE-GUI (WSL)** from the Start menu: it starts the GUI in Debian
and opens <http://127.0.0.1:8143>. **Update the suite in WSL** installs the
latest release there again. Uninstalling removes the Windows programs only;
Debian and everything in it stay.

The Windows OFE-GUI on its own (the "OFE-GUI and OFE-Plot only" choice;
"OFE-GUI and plot-go only" up to suite 0.6.6) has no engine. It fits on another machine: give that machine's GUI in the form's
"Remote onefite-gui" field, for example `http://127.0.0.1:8143` for the one
in WSL.

## Updating

From suite 0.6.0 on, OFE-GUI shows a card in its bottom-right corner when a
newer suite is published here, with what to type:

- Linux and WSL (the `.deb` packages): `sudo /opt/onefite-go/bin/onefite-gui -update`
  checks and updates the installed OFE-Go, OFE-GUI and OFEpp packages.
  A Windows-managed WSL install also adds OFEpp if it is missing. APT keeps
  edited configuration files.
- Windows: **Update now** in OFE-GUI's About box (click the logo) runs the new
  installer, which also updates the suite in WSL. From suite 0.6.2 on the
  GUI in WSL (Start menu > **OFE-GUI (WSL)**) has it too.
- macOS: `brew update && brew upgrade onefite-go onefite-go-gui` (and
  `brew upgrade --cask ofe-gui` if you have the app). Add `onefite-rakupp`
  to the formula upgrade command if it is installed. OFE-GUI's update
  command includes it automatically.

`onefite update --check` only says whether there is one. `--pre`
(`-update-pre` for the GUI, or `OFE_UPDATE_CHANNEL=pre`) includes the
pre-release suites.

## The zips: OFE-GUI or OFE-Plot on their own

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

- OFE-Plot (`plot-go`): [OneFit-Engine-plot](https://github.com/fitteia/OneFit-Engine-plot), public.
- OFE-Raku, the reference engine: [OneFit-Engine](https://github.com/fitteia/OneFit-Engine), public.
- The engine libraries the OFE-Go packages build:
  [OneFit-Engine-C](https://github.com/fitteia/OneFit-Engine-C),
  [OneFit-Engine-minuit](https://github.com/fitteia/OneFit-Engine-minuit) and
  [OneFit-Engine-ext-florence](https://github.com/fitteia/OneFit-Engine-ext-florence), public.
- **OFE-Go and OFE-GUI: the complete source of every release published here
  is available on request.** Write to pj.sebastiao@gmail.com, naming the
  release (for example `suite-0.9.21`).

## Making a release (maintainers)

The whole path, from the components' tags to this repository, is in
[RELEASING.md](RELEASING.md); this is its last step.

```sh
scripts/make-suite-release.sh suite-0.9.21 v0.9.6 v0.9.21 v1.2.2 1.3.10
git add Formula Casks && git commit -m "Formulas: suite-0.9.21" && git push origin main
scripts/make-suite-release.sh --publish suite-0.9.21 v0.9.6 v0.9.21 v1.2.2 1.3.10
```

The arguments are the suite tag, then the OFE-Go, OFE-GUI, OFE-Plot and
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

# OFE-GUI.app: a start icon for OFE-GUI in /Applications. A click opens a
# Terminal window that runs onefite-gui (from the onefite-go-gui formula),
# or only opens the browser if OFE-GUI is already running.
# scripts/make-suite-release.sh sets the url, sha256 and version at each
# suite release (one zip for Apple Silicon and Intel: the app is a script).
cask "ofe-gui" do
  version "0.0.0"
  sha256 "0000000000000000000000000000000000000000000000000000000000000000"

  url "https://github.com/fitteia/OneFit-Engine-Releases/releases/download/suite-0.0.0/ofe-gui-app-0.0.0.zip"
  name "OFE-GUI"
  desc "Start icon for OFE-GUI, the browser front end of OFE-Go"
  homepage "https://github.com/fitteia/OneFit-Engine-Releases"

  depends_on formula: "fitteia/ofe/onefite-go-gui"
  depends_on macos: ">= :big_sur"

  app "OFE-GUI.app"

  zap trash: "~/Library/Application Support/OFE-GUI"

  caveats <<~EOS
    OFE-GUI.app is not signed yet, so macOS blocks it the first time:
      macOS 15 and later: open it once, then System Settings > Privacy &
        Security > Open Anyway.
      macOS 11 to 14: Control-click OFE-GUI in Applications > Open.

    A click opens a Terminal window running onefite-gui (close the window,
    or press Ctrl+C, to stop it); if OFE-GUI is already running, it only
    opens http://127.0.0.1:8143 in the browser. Extra onefite-gui flags,
    one per line (e.g. -enable-terminal), go in:
      ~/Library/Application Support/OFE-GUI/onefite-gui.args
  EOS
end

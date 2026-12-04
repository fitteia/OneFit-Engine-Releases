# OFE-GUI.app: a start icon for OFE-GUI in /Applications. A click opens a
# Terminal window that runs onefite-gui (from the onefite-go-gui formula),
# or only opens the browser if OFE-GUI is already running.
# scripts/make-suite-release.sh sets the url, sha256 and version at each
# suite release (one zip for Apple Silicon and Intel: the app is a script).
cask "ofe-gui" do
  version "0.6.6"
  sha256 "69274f021c09c17184d04df33b0cf37a7d7c786bf93bf3bb166c72164652b12c"

  url "https://github.com/fitteia/OneFit-Engine-Releases/releases/download/suite-0.6.6/ofe-gui-app-0.6.6.zip"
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

    Each way of starting OFE-GUI is a profile, a file of onefite-gui flags
    (one per line, e.g. --ssh ofe@server and --addr 127.0.0.1:8145 for a
    GUI on a server), in:
      ~/Library/Application Support/OFE-GUI/profiles/NAME.args
    Local.args is made on the first click. With more than one profile a
    click lists them, the last one started preselected. The chosen profile
    runs in a Terminal window (close it, or press Ctrl+C, to stop it); one
    already running is only opened in the browser.
  EOS
end

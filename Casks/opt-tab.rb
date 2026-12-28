cask "opt-tab" do
  version "0.1.0"
  sha256 "bc3593f22dbd457bad32c63fe0da4e02b56220ac4a63b66f3cc3aa987fadcbc6"

  url "https://github.com/mtskf/opt-tab/releases/download/v#{version}/OptTab.zip",
      verified: "github.com/mtskf/opt-tab/"
  name "OptTab"
  desc "Switches between the windows of the current app"
  homepage "https://mtskf.github.io/opt-tab/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "OptTab.app"

  uninstall quit: "local.opttab"

  zap trash: "~/Library/Preferences/local.opttab.plist"

  caveats <<~EOS
    OptTab is not notarised by Apple, so macOS stops it the first time:
      1. Open OptTab, and choose Done in the warning.
      2. In System Settings > Privacy & Security, scroll down, choose
         Open Anyway, and then Open.

    After an update, expect to grant OptTab's permission again: remove the
    old entry from the list in System Settings first.

    Other switchers that use Option+Tab must be quit. One of them has the
    same name: opttab, from konaito/tap.
  EOS
end

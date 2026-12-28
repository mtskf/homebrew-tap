# Homebrew tap for OptTab

[OptTab](https://github.com/mtskf/opt-tab) is a small macOS menu bar app that switches between the windows of
the current app. To install it:

    brew install --cask mtskf/tap/opt-tab

The cask is named `opt-tab`. `opttab`, from `konaito/tap`, is a different app with the same name, and both
use Option+Tab, so run only one of them.

OptTab is not notarised by Apple, so macOS stops it the first time.
[Install](https://github.com/mtskf/opt-tab#install) says how to open it.

## Update the cask

After a new release of OptTab, run the
[Cask](https://github.com/mtskf/homebrew-tap/actions/workflows/cask.yml) workflow. It changes the version and
the checksum, tests the cask, and commits it.

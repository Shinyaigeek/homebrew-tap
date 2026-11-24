# Shinyaigeek/homebrew-tap

Homebrew formulae for [pairtty](https://github.com/Shinyaigeek/pairtty).

```sh
brew install Shinyaigeek/tap/pairtty
```

The formula installs the binary pairtty's GitHub Release publishes for your OS and CPU (Linux or macOS, x64 or arm64) and checks it against the release's `.sha256` file. `brew upgrade pairtty` moves to the latest release.

`Formula/pairtty.rb` is written by `update.sh` from the latest release, hourly and on `workflow_dispatch`. Nothing in it is edited by hand.

class Pairtty < Formula
  desc "Screen you and your coding agent share in the terminal"
  homepage "https://shinyaigeek.github.io/pairtty/"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Shinyaigeek/pairtty/releases/download/v0.1.0/pairtty-darwin-arm64"
      sha256 "804a703ca2159fbfa3b038b9d746cf6aa4ea31b67082e28e98ff1f39107578ef"
    end
    on_intel do
      url "https://github.com/Shinyaigeek/pairtty/releases/download/v0.1.0/pairtty-darwin-x64"
      sha256 "efe20521d5e5f95ab9a27b23fda9df86f65f28161e0648bda01cdb9e3600a3ec"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Shinyaigeek/pairtty/releases/download/v0.1.0/pairtty-linux-arm64"
      sha256 "d18dd3970e9373ec6dcc409aad12c6efbfc7399b2a358acdf9a4b417430827a3"
    end
    on_intel do
      url "https://github.com/Shinyaigeek/pairtty/releases/download/v0.1.0/pairtty-linux-x64"
      sha256 "5152f8600260430af91b83472781bf314ef61b76fa8f85f5a3c66587c927b263"
    end
  end

  def install
    bin.install Dir["pairtty-*"].first => "pairtty"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pairtty --version")
  end
end

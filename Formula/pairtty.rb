class Pairtty < Formula
  desc "Screen you and your coding agent share in the terminal"
  homepage "https://shinyaigeek.github.io/pairtty/"
  version "0.1.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Shinyaigeek/pairtty/releases/download/v0.1.2/pairtty-darwin-arm64"
      sha256 "d7ddf97b0f518ef94d3ee82bda8ce59db0c92c7e1f3e0b8e7bc68548c7c0b214"
    end
    on_intel do
      url "https://github.com/Shinyaigeek/pairtty/releases/download/v0.1.2/pairtty-darwin-x64"
      sha256 "b561be5bd0e26a3fcc84a0df6b1761bfc4f669c7e4874300d95591adb9e368ca"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Shinyaigeek/pairtty/releases/download/v0.1.2/pairtty-linux-arm64"
      sha256 "775848a8528cf0306cee2188166381e298af4dd1ad0e3e9f3647daefed539165"
    end
    on_intel do
      url "https://github.com/Shinyaigeek/pairtty/releases/download/v0.1.2/pairtty-linux-x64"
      sha256 "2555d93ed7b37b17b21ed64817c126414536a117a8212e366735b2953c27ccc7"
    end
  end

  def install
    bin.install Dir["pairtty-*"].first => "pairtty"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pairtty --version")
  end
end

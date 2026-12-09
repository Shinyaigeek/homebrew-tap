class Pairtty < Formula
  desc "Screen you and your coding agent share in the terminal"
  homepage "https://shinyaigeek.github.io/pairtty/"
  version "0.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Shinyaigeek/pairtty/releases/download/v0.2.0/pairtty-darwin-arm64"
      sha256 "b1d1a721842043170ef2f538f47ab972d15e3f03ecb30a5da9fa34eaa961c9fd"
    end
    on_intel do
      url "https://github.com/Shinyaigeek/pairtty/releases/download/v0.2.0/pairtty-darwin-x64"
      sha256 "94a3d32a47639f180c4fb0ac32043fa66150c3ecbdfa39204d6b5d391d05a232"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Shinyaigeek/pairtty/releases/download/v0.2.0/pairtty-linux-arm64"
      sha256 "07a29e0036aac2468e9b4a43c60b3a5771404a9ba8cfc41d00434d1bb0d29a6c"
    end
    on_intel do
      url "https://github.com/Shinyaigeek/pairtty/releases/download/v0.2.0/pairtty-linux-x64"
      sha256 "847a9d420760c1100eebabdd7a989d9cac8a4cafb437b60f7713df65672bbee5"
    end
  end

  def install
    bin.install Dir["pairtty-*"].first => "pairtty"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pairtty --version")
  end
end

class Pairtty < Formula
  desc "Screen you and your coding agent share in the terminal"
  homepage "https://shinyaigeek.github.io/pairtty/"
  version "0.2.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Shinyaigeek/pairtty/releases/download/v0.2.1/pairtty-darwin-arm64"
      sha256 "7032c817344f3f1a59e6740a1388fd312acf69b97edbc23565914450e7ad8c06"
    end
    on_intel do
      url "https://github.com/Shinyaigeek/pairtty/releases/download/v0.2.1/pairtty-darwin-x64"
      sha256 "d972afff4de88d6897ab4819e699919433d6b59918ee985a6d6dc971b773b68e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Shinyaigeek/pairtty/releases/download/v0.2.1/pairtty-linux-arm64"
      sha256 "0d4728edeb9fb25c4d3c993d723ad172e5d10ebc68b9a0858bb7cd207800d361"
    end
    on_intel do
      url "https://github.com/Shinyaigeek/pairtty/releases/download/v0.2.1/pairtty-linux-x64"
      sha256 "81d09f2aba85407e45b423a6d8d84c344162fdd72c8570e3f00bc0dbf9dbc0e2"
    end
  end

  def install
    bin.install Dir["pairtty-*"].first => "pairtty"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pairtty --version")
  end
end

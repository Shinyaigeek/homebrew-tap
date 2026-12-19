class Pairtty < Formula
  desc "Screen you and your coding agent share in the terminal"
  homepage "https://shinyaigeek.github.io/pairtty/"
  version "0.3.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Shinyaigeek/pairtty/releases/download/v0.3.0/pairtty-darwin-arm64"
      sha256 "14d387b5419aef0db270379adeeb9adb4f938466b4a3f03836c3a45d311603db"
    end
    on_intel do
      url "https://github.com/Shinyaigeek/pairtty/releases/download/v0.3.0/pairtty-darwin-x64"
      sha256 "ebea15c71b6087d02b10e3560260f2553b7a545cc6ef7205b592e38204f20957"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Shinyaigeek/pairtty/releases/download/v0.3.0/pairtty-linux-arm64"
      sha256 "ffbbdcbc31f90491498906682fa911d08d276802895574512272a4724f85ab0a"
    end
    on_intel do
      url "https://github.com/Shinyaigeek/pairtty/releases/download/v0.3.0/pairtty-linux-x64"
      sha256 "6b5820f2b12343608dee5925f84d665ab4ae13d92bbf9847e893cc55e59aef99"
    end
  end

  def install
    bin.install Dir["pairtty-*"].first => "pairtty"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pairtty --version")
  end
end

#!/bin/sh
# Writes Formula/pairtty.rb for one pairtty release.
# Usage: render.sh <version without v> <base url> <sha linux-x64> <sha linux-arm64> <sha darwin-x64> <sha darwin-arm64>
# <base url> is the directory the four binaries are under, normally
# https://github.com/Shinyaigeek/pairtty/releases/download/v<version>
set -eu
version=$1 base=$2 lx=$3 la=$4 dx=$5 da=$6
mkdir -p "$(dirname "$0")/Formula"
cat > "$(dirname "$0")/Formula/pairtty.rb" <<EOF
class Pairtty < Formula
  desc "Screen you and your coding agent share in the terminal"
  homepage "https://shinyaigeek.github.io/pairtty/"
  version "$version"
  license "MIT"

  on_macos do
    on_arm do
      url "$base/pairtty-darwin-arm64"
      sha256 "$da"
    end
    on_intel do
      url "$base/pairtty-darwin-x64"
      sha256 "$dx"
    end
  end

  on_linux do
    on_arm do
      url "$base/pairtty-linux-arm64"
      sha256 "$la"
    end
    on_intel do
      url "$base/pairtty-linux-x64"
      sha256 "$lx"
    end
  end

  def install
    bin.install Dir["pairtty-*"].first => "pairtty"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pairtty --version")
  end
end
EOF
echo "wrote Formula/pairtty.rb for $version"

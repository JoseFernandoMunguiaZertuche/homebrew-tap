class Grite < Formula
  desc "Issue tracker that lives in your repo, built for AI agents and humans"
  homepage "https://github.com/tokenshore/grite"
  version "0.5.4"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/tokenshore/grite/releases/download/v0.5.4/grite-0.5.4-x86_64-apple-darwin.tar.gz"
      sha256 "730f266e24bca1c342aceb92dd0464a632c9a07115cc5e52ae7ed30208dfda00"
    end
    on_arm do
      url "https://github.com/tokenshore/grite/releases/download/v0.5.4/grite-0.5.4-aarch64-apple-darwin.tar.gz"
      sha256 "40ecd1d9d7e09deab4de881cd76e7f06ccd507a61c286d9581e21e4c9b8ea93c"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/tokenshore/grite/releases/download/v0.5.4/grite-0.5.4-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "205ea8f3e665dcdd623c3a6366e9f04d632a671513d25b9d4c2c82604c9c1faa"
    end
    on_arm do
      url "https://github.com/tokenshore/grite/releases/download/v0.5.4/grite-0.5.4-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "9dabf4f971ec1cfcbf5ea2ec966edf7dcb681773208bce0e95d27ff844d1b2b3"
    end
  end

  def install
    bin.install "grite"
  end

  test do
    system "#{bin}/grite", "--version"
  end
end

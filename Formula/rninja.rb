class Rninja < Formula
  desc "Drop-in replacement for Ninja build system with caching and improved scheduling"
  homepage "https://github.com/neul-labs/rninja"
  version "0.1.3"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/neul-labs/rninja/releases/download/v0.1.3/rninja-0.1.3-x86_64-apple-darwin.tar.gz"
      sha256 "b0092152ba9a8d8eb8cdb762e7089185ab51e404567abdae618a5ba446d92463"
    end
    on_arm do
      url "https://github.com/neul-labs/rninja/releases/download/v0.1.3/rninja-0.1.3-aarch64-apple-darwin.tar.gz"
      sha256 "a6070fa8d83e69989c6264e7c1a5f29ece02deefe8c6c89dd9db710ce7a86067"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/neul-labs/rninja/releases/download/v0.1.3/rninja-0.1.3-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f31d94c499dda04732c7e9a9b5705c4b7f591acd0941ab1a83123213fd1f4e5f"
    end
    on_arm do
      url "https://github.com/neul-labs/rninja/releases/download/v0.1.3/rninja-0.1.3-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "5e2a423da6a29e7b2aa6b6c7062c0cf7e17a34f2cdb30dbc37bc1a9e664fe1a2"
    end
  end

  def install
    bin.install "rninja"
    bin.install "rninja-cached"
    bin.install "rninja-daemon"
  end

  test do
    system "#{bin}/rninja", "--version"
  end
end

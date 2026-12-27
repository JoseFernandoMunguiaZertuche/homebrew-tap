class Recurl < Formula
  desc "Drop-in curl replacement with automatic anti-bot bypass"
  homepage "https://github.com/neul-labs/recurl"
  version "0.1.2"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/neul-labs/recurl/releases/download/v0.1.2/recurl-darwin-x86_64.tar.gz"
      sha256 "78575844aa91c4e8ac6dd9be63b1b25cbfe00ba51611bb4b3e25bac4a6778d5a"
    else
      url "https://github.com/neul-labs/recurl/releases/download/v0.1.2/recurl-darwin-aarch64.tar.gz"
      sha256 "10c24d5cc5f537e4ba8bcc3a71e8481430e0cc82f7b6ed43c692c7aa0853e1ff"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/neul-labs/recurl/releases/download/v0.1.2/recurl-linux-x86_64.tar.gz"
      sha256 "e278e693e32cfdc6fb3524a5ce18ba3c2ea23cf55243e984f67c0aaebeaa8067"
    else
      url "https://github.com/neul-labs/recurl/releases/download/v0.1.2/recurl-linux-aarch64.tar.gz"
      sha256 "d331446d8ba27bcb219d860558e4eae06aa1300d4ea5a8fc7c0a89821487b102"
    end
  end

  def install
    bin.install "bin/recurl"
    bin.install "bin/recurld" if File.exist?("bin/recurld")
  end

  test do
    system "#{bin}/recurl", "--version"
    system "#{bin}/recurl", "-s", "https://httpbin.org/get"
  end
end

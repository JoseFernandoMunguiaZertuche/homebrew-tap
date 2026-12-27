class Rpytest < Formula
  desc "Rust-powered, drop-in replacement for pytest"
  homepage "https://github.com/neul-labs/rpytest"
  version "0.1.3"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/neul-labs/rpytest/releases/download/v0.1.3/rpytest-0.1.3-x86_64-apple-darwin.tar.gz"
      sha256 "b89dd16643928f8d5874f04b00c9b2e54ea29aaa33155b9fd841c8cb084179bc"
    else
      url "https://github.com/neul-labs/rpytest/releases/download/v0.1.3/rpytest-0.1.3-aarch64-apple-darwin.tar.gz"
      sha256 "f55c2d869f2f9d5b3ec46486e71971fe6161203298a36360c31d54ff84f469f1"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/neul-labs/rpytest/releases/download/v0.1.3/rpytest-0.1.3-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "6958626ed9a5c45ed7a5607dd0c4535d9cfbf1d32de7a62080ab004e19d447a8"
    else
      url "https://github.com/neul-labs/rpytest/releases/download/v0.1.3/rpytest-0.1.3-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d4ca2e26524d960a2dda34a23a710ab6e0575356f9b99ce65fe3c777555099c6"
    end
  end

  def install
    bin.install "rpytest"
  end

  test do
    system "#{bin}/rpytest", "--version"
  end
end

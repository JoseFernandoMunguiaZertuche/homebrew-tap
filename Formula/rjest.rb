class Rjest < Formula
  desc "A fast Jest-compatible test runner written in Rust"
  homepage "https://github.com/neul-labs/rjest"
  version "0.1.3"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/neul-labs/rjest/releases/download/v0.1.3/rjest-macos-x86_64.tar.gz"
      sha256 "bd9df542e3821912485129490fa7917c043c2e18e310018d937683cf68f45950"
    else
      url "https://github.com/neul-labs/rjest/releases/download/v0.1.3/rjest-macos-arm64.tar.gz"
      sha256 "8b7dcd8183263d51d0b8ce1489038672819a4f93bdf231b62dc752cfbf8ed4c5"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/neul-labs/rjest/releases/download/v0.1.3/rjest-linux-x86_64.tar.gz"
      sha256 "78f28525640754a2468f39649e16ca2dceffa8a943091432e8ace23202cc3ef1"
    else
      url "https://github.com/neul-labs/rjest/releases/download/v0.1.3/rjest-linux-aarch64.tar.gz"
      sha256 "dc1442c3640cc2f233c8fab8db51a3cda24d18ac88f2315c9d319871566ecfe9"
    end
  end

  def install
    bin.install "jest"
    bin.install "jestd"
  end

  test do
    system "#{bin}/jest", "--version"
  end
end

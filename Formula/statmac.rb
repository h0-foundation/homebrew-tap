class Statmac < Formula
  desc "Network privacy toolkit for people who read packet headers recreationally"
  homepage "https://nullfoundation.org"
  license "MIT"
  version "0.1.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/h0-foundation/statmac/releases/download/v0.1.0/statmac-Darwin-arm64.tar.gz"
      sha256 "PLACEHOLDER_ARM64_SHA256"
    else
      url "https://github.com/h0-foundation/statmac/releases/download/v0.1.0/statmac-Darwin-x86_64.tar.gz"
      sha256 "PLACEHOLDER_X86_64_SHA256"
    end
  end

  def install
    bin.install "statmac"
  end

  test do
    assert_match "STATMAC", shell_output("#{bin}/statmac --version")
  end
end

class Statmac < Formula
  desc "Network privacy toolkit for people who read packet headers recreationally"
  homepage "https://nullfoundation.org"
  license "MIT"
  version "0.1.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/h0-foundation/statmac/releases/download/v0.1.0/statmac-Darwin-arm64.tar.gz"
      sha256 "7035016941eff75039bb568e4425dea617979772afa5b79a5647c9a4db458155"
    else
      url "https://github.com/h0-foundation/statmac/releases/download/v0.1.0/statmac-Darwin-x86_64.tar.gz"
      sha256 "86d402f2733c29ff436317ff9968964dc657ace03cea5530aaa6ecfdc11f4229"
    end
  end

  def install
    bin.install "statmac"
  end

  test do
    assert_match "STATMAC", shell_output("#{bin}/statmac --version")
  end
end

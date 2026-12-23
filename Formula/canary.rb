class Canary < Formula
  desc "Local Interactive Brokers (IBKR) MCP server, risk-desk CLI and daemon"
  homepage "https://osauer.dev/canary/"
  version "4.5.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/osauer/canary/releases/download/v#{version}/canary-v#{version}-darwin-arm64.tar.gz"
      sha256 "65d4506a2b5a0a416ce371da76e30c176e77049411438c257f19e341f0484328"
    else
      url "https://github.com/osauer/canary/releases/download/v#{version}/canary-v#{version}-darwin-amd64.tar.gz"
      sha256 "21394e263c80b5b8b1cf65c58a95efd6996fd62f2885dbbd851be81846e40a2d"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/osauer/canary/releases/download/v#{version}/canary-v#{version}-linux-arm64.tar.gz"
      sha256 "856f46a3f60e776ca10dd0d034f49c1dd5d74fb2b46bbc443c52ed8ea2704795"
    else
      url "https://github.com/osauer/canary/releases/download/v#{version}/canary-v#{version}-linux-amd64.tar.gz"
      sha256 "d4fed7de90244bb85c7e97ef0cf37bf4ac6e23ac58e955d8d951bf4f411e3101"
    end
  end

  def install
    bin.install "canary"
  end

  def caveats
    <<~EOS
      This formula installs the standard Canary binary (never canary-trading).
      Requires IB Gateway 10.37+ or TWS running locally with API socket access enabled.

      Quick start:
        canary status
        canary brief
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/canary version")
  end
end

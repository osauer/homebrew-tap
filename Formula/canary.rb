class Canary < Formula
  desc "Local Interactive Brokers (IBKR) MCP server, risk-desk CLI and daemon"
  homepage "https://osauer.dev/canary/"
  version "3.55.2"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/osauer/canary/releases/download/v#{version}/canary-v#{version}-darwin-arm64.tar.gz"
      sha256 "e5bfbf51b0a383805d842580a95b7f48a01480c5c82b332d613008d6874f9968"
    else
      url "https://github.com/osauer/canary/releases/download/v#{version}/canary-v#{version}-darwin-amd64.tar.gz"
      sha256 "2e2d13c2c5767cede79a7229cf25f333a879560463e67a2b1150957fd0118e03"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/osauer/canary/releases/download/v#{version}/canary-v#{version}-linux-arm64.tar.gz"
      sha256 "7320e9b05ac8d2d38ee53574cd6fedc3039aa07be7d4b89bb03b54e4ee969443"
    else
      url "https://github.com/osauer/canary/releases/download/v#{version}/canary-v#{version}-linux-amd64.tar.gz"
      sha256 "16e3746b8bdc02fba34c147a12f743cebba8860487ffb8375c84da0a4f9983b7"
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

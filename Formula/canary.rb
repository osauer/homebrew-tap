class Canary < Formula
  desc "Local Interactive Brokers (IBKR) MCP server, risk-desk CLI and daemon"
  homepage "https://osauer.dev/canary/"
  version "4.6.2"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/osauer/canary/releases/download/v#{version}/canary-v#{version}-darwin-arm64.tar.gz"
      sha256 "040e214dd7b93dc51e9fe72bca01bf6c9e4a1ebceb180089ae8e4f1b4546d618"
    else
      url "https://github.com/osauer/canary/releases/download/v#{version}/canary-v#{version}-darwin-amd64.tar.gz"
      sha256 "fe270d94cf17abd746e56df74b283fa13fa464c1b3d90f450c1eb2ee8940a3d5"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/osauer/canary/releases/download/v#{version}/canary-v#{version}-linux-arm64.tar.gz"
      sha256 "2ea424920669bad4d0f99dd97b6c8a3ecc4b506c2b0ce77c3dab6f05c976bc31"
    else
      url "https://github.com/osauer/canary/releases/download/v#{version}/canary-v#{version}-linux-amd64.tar.gz"
      sha256 "411723a4bdc66b716272d6566ce8459a76853ac83f139a1ca0b64985f6039f48"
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

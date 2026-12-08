class AzGo < Formula
  desc "Azure CLI alternative written in Go"
  homepage "https://github.com/dobbo-ca/azure-go-cli"
  version "v2.1.0"
  license "MIT"

  # Conflict with official Azure CLI
  conflicts_with "azure-cli", because: "both install 'az' binary"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/dobbo-ca/azure-go-cli/releases/download/v2.1.0/az-go-v2.1.0-darwin-arm64.tar.gz"
      sha256 "1abd8a0cbb12a4539a359c103f5e7a771a43236357e6c203472ca97df391bb5e"
    end
    if Hardware::CPU.intel?
      url "https://github.com/dobbo-ca/azure-go-cli/releases/download/v2.1.0/az-go-v2.1.0-darwin-amd64.tar.gz"
      sha256 "8d59e2c40523d280ef31b30ca9065bb2292830541b63ac8531a49f910380f8e3"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/dobbo-ca/azure-go-cli/releases/download/v2.1.0/az-go-v2.1.0-linux-arm64.tar.gz"
      sha256 "d622b7d7cd30f56907fe3e1136dd8f59f31445018b82a5d5f4097edd2871baa6"
    end
    if Hardware::CPU.intel?
      url "https://github.com/dobbo-ca/azure-go-cli/releases/download/v2.1.0/az-go-v2.1.0-linux-amd64.tar.gz"
      sha256 "c36a04805a21fda00051ec2919c2c3c95aab4344da2c9ac1385769f75a1c59da"
    end
  end

  def install
    bin.install "az"
  end

  test do
    system "#{bin}/az", "--version"
  end
end

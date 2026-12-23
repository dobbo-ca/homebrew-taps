class AzGo < Formula
  desc "Azure CLI alternative written in Go"
  homepage "https://github.com/dobbo-ca/azure-go-cli"
  version "v2.2.4"
  license "MIT"

  # Conflict with official Azure CLI
  conflicts_with "azure-cli", because: "both install 'az' binary"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/dobbo-ca/azure-go-cli/releases/download/v2.2.4/az-go-v2.2.4-darwin-arm64.tar.gz"
      sha256 "31ba19475d37ffb18f46258df8ee140ee9336d6c543bd2c8de4d58d782d0e933"
    end
    if Hardware::CPU.intel?
      url "https://github.com/dobbo-ca/azure-go-cli/releases/download/v2.2.4/az-go-v2.2.4-darwin-amd64.tar.gz"
      sha256 "66e2f6151c377765befa1cf36064e2d8b67f50dae98d79059cfa0cedac8aa16b"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/dobbo-ca/azure-go-cli/releases/download/v2.2.4/az-go-v2.2.4-linux-arm64.tar.gz"
      sha256 "addd7cbf78c26d883f5eba37cda8e63194d4977a05c63399b589688abd7ce786"
    end
    if Hardware::CPU.intel?
      url "https://github.com/dobbo-ca/azure-go-cli/releases/download/v2.2.4/az-go-v2.2.4-linux-amd64.tar.gz"
      sha256 "e6e9cf898a7271abf9cc766cc87e70d41829136f6a2a54fe95293f4e796780e6"
    end
  end

  def install
    bin.install "az"
  end

  test do
    system "#{bin}/az", "--version"
  end
end

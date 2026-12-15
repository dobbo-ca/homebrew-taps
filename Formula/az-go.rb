class AzGo < Formula
  desc "Azure CLI alternative written in Go"
  homepage "https://github.com/dobbo-ca/azure-go-cli"
  version "v2.2.1"
  license "MIT"

  # Conflict with official Azure CLI
  conflicts_with "azure-cli", because: "both install 'az' binary"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/dobbo-ca/azure-go-cli/releases/download/v2.2.1/az-go-v2.2.1-darwin-arm64.tar.gz"
      sha256 "3bef0c860221b7a4d53a0db52196c86163be349afcc4762579c70bf6697eafce"
    end
    if Hardware::CPU.intel?
      url "https://github.com/dobbo-ca/azure-go-cli/releases/download/v2.2.1/az-go-v2.2.1-darwin-amd64.tar.gz"
      sha256 "ffcd37cc3bd2b4179275010fc146477c4e2c31cc9de05ea5596516429fe693e4"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/dobbo-ca/azure-go-cli/releases/download/v2.2.1/az-go-v2.2.1-linux-arm64.tar.gz"
      sha256 "93d781a441fe5ef61618793dd5460f55f190f94d809f37f2d5e9b4f875a99ea3"
    end
    if Hardware::CPU.intel?
      url "https://github.com/dobbo-ca/azure-go-cli/releases/download/v2.2.1/az-go-v2.2.1-linux-amd64.tar.gz"
      sha256 "c89511d7df593df9bf0d6d85e889d94d865d57bcb877fd4ad4366753ffd49ea3"
    end
  end

  def install
    bin.install "az"
  end

  test do
    system "#{bin}/az", "--version"
  end
end

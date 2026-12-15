class AzGo < Formula
  desc "Azure CLI alternative written in Go"
  homepage "https://github.com/dobbo-ca/azure-go-cli"
  version "v2.2.2"
  license "MIT"

  # Conflict with official Azure CLI
  conflicts_with "azure-cli", because: "both install 'az' binary"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/dobbo-ca/azure-go-cli/releases/download/v2.2.2/az-go-v2.2.2-darwin-arm64.tar.gz"
      sha256 "0c05c35a4374b16b53b6b4cb00b0de94c8e1993f5f66ccd81c2fa8a80706df9d"
    end
    if Hardware::CPU.intel?
      url "https://github.com/dobbo-ca/azure-go-cli/releases/download/v2.2.2/az-go-v2.2.2-darwin-amd64.tar.gz"
      sha256 "a4d96c6bf868e8c49a0aed43f15b14365bbc554fb6a9e5aed207459e3f7a5a83"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/dobbo-ca/azure-go-cli/releases/download/v2.2.2/az-go-v2.2.2-linux-arm64.tar.gz"
      sha256 "01a4a0044f2f7e9b2b0b0d7baa6cb4391a8cc4cdbfdc35204cedde83d950e731"
    end
    if Hardware::CPU.intel?
      url "https://github.com/dobbo-ca/azure-go-cli/releases/download/v2.2.2/az-go-v2.2.2-linux-amd64.tar.gz"
      sha256 "9205666ce3987f99557bfdcde9ea9bce22b3d7a012b88dc21d8ce5e28d5e0031"
    end
  end

  def install
    bin.install "az"
  end

  test do
    system "#{bin}/az", "--version"
  end
end

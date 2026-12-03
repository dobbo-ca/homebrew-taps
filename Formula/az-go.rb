class AzGo < Formula
  desc "Azure CLI alternative written in Go"
  homepage "https://github.com/dobbo-ca/azure-go-cli"
  version "v2.0.0"
  license "MIT"

  # Conflict with official Azure CLI
  conflicts_with "azure-cli", because: "both install 'az' binary"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/dobbo-ca/azure-go-cli/releases/download/v2.0.0/az-go-v2.0.0-darwin-arm64.tar.gz"
      sha256 "ecd09fc51b4cfcaf0f8dcb7881be09a114fb933bc12db8a280951c608d5230f9"
    end
    if Hardware::CPU.intel?
      url "https://github.com/dobbo-ca/azure-go-cli/releases/download/v2.0.0/az-go-v2.0.0-darwin-amd64.tar.gz"
      sha256 "fc6644c5b66efe24b14cd1343ca5000bf9c6fb0736f1ab9cc68bc4a6d57c410c"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/dobbo-ca/azure-go-cli/releases/download/v2.0.0/az-go-v2.0.0-linux-arm64.tar.gz"
      sha256 "91ef96030ce8c50a3eef455bcf53d1c9e46b2ce7fb3d11b40da8d0232ac64aff"
    end
    if Hardware::CPU.intel?
      url "https://github.com/dobbo-ca/azure-go-cli/releases/download/v2.0.0/az-go-v2.0.0-linux-amd64.tar.gz"
      sha256 "d859e868ab2fb0b78994d50b348d511977120b6952faa3b7c194a3b5c4815183"
    end
  end

  def install
    bin.install "az"
  end

  test do
    system "#{bin}/az", "--version"
  end
end

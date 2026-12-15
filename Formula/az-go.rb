class AzGo < Formula
  desc "Azure CLI alternative written in Go"
  homepage "https://github.com/dobbo-ca/azure-go-cli"
  version "v2.2.3"
  license "MIT"

  # Conflict with official Azure CLI
  conflicts_with "azure-cli", because: "both install 'az' binary"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/dobbo-ca/azure-go-cli/releases/download/v2.2.3/az-go-v2.2.3-darwin-arm64.tar.gz"
      sha256 "c1b063dd1e220cfca89b29ccbd1e0fbd3a6d1c16900616d2d1cdc5cce4c9ca5a"
    end
    if Hardware::CPU.intel?
      url "https://github.com/dobbo-ca/azure-go-cli/releases/download/v2.2.3/az-go-v2.2.3-darwin-amd64.tar.gz"
      sha256 "255714106fe03c34b286c3bd48b6d5737f67bdf825e77643e65c204bfd3a65b5"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/dobbo-ca/azure-go-cli/releases/download/v2.2.3/az-go-v2.2.3-linux-arm64.tar.gz"
      sha256 "cfdfeb82e56f344b80205c3226bff969cb8d375461d419b317d7f1423295ded9"
    end
    if Hardware::CPU.intel?
      url "https://github.com/dobbo-ca/azure-go-cli/releases/download/v2.2.3/az-go-v2.2.3-linux-amd64.tar.gz"
      sha256 "7fb3d2bc12922a7159856cf5064e6e09d639f5c2e054a0504fd38edfbbb7c52a"
    end
  end

  def install
    bin.install "az"
  end

  test do
    system "#{bin}/az", "--version"
  end
end

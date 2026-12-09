class AzGo < Formula
  desc "Azure CLI alternative written in Go"
  homepage "https://github.com/dobbo-ca/azure-go-cli"
  version "v2.2.0"
  license "MIT"

  # Conflict with official Azure CLI
  conflicts_with "azure-cli", because: "both install 'az' binary"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/dobbo-ca/azure-go-cli/releases/download/v2.2.0/az-go-v2.2.0-darwin-arm64.tar.gz"
      sha256 "c737b71a121cd66bef9de4e1b0f3135f99dd1256287eb2861115415298e950d2"
    end
    if Hardware::CPU.intel?
      url "https://github.com/dobbo-ca/azure-go-cli/releases/download/v2.2.0/az-go-v2.2.0-darwin-amd64.tar.gz"
      sha256 "6bd639b376a24bb86ab5f95e5d218f4570e3bb5ae125276aa68133ad324beb35"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/dobbo-ca/azure-go-cli/releases/download/v2.2.0/az-go-v2.2.0-linux-arm64.tar.gz"
      sha256 "d3c49a43494ba2c1b84c2cc9cdbf93a7528ef00e620602db17acd06834684adb"
    end
    if Hardware::CPU.intel?
      url "https://github.com/dobbo-ca/azure-go-cli/releases/download/v2.2.0/az-go-v2.2.0-linux-amd64.tar.gz"
      sha256 "0f807cbfe68015e89abed200f0e3cdec224f47c82ed73dfe0067f1abe514137f"
    end
  end

  def install
    bin.install "az"
  end

  test do
    system "#{bin}/az", "--version"
  end
end

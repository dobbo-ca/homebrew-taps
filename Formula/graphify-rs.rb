class GraphifyRs < Formula
  desc "Turn a codebase into a queryable knowledge graph (Rust port of graphify-rs)"
  homepage "https://github.com/dobbo-ca/graphify-rs"
  version "v0.12.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/dobbo-ca/graphify-rs/releases/download/v0.12.0/graphify-rs-v0.12.0-darwin-arm64.tar.gz"
      sha256 "0000000000000000000000000000000000000000000000000000000000000000"
    end
    if Hardware::CPU.intel?
      url "https://github.com/dobbo-ca/graphify-rs/releases/download/v0.12.0/graphify-rs-v0.12.0-darwin-amd64.tar.gz"
      sha256 "0000000000000000000000000000000000000000000000000000000000000000"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/dobbo-ca/graphify-rs/releases/download/v0.12.0/graphify-rs-v0.12.0-linux-arm64.tar.gz"
      sha256 "0000000000000000000000000000000000000000000000000000000000000000"
    end
    if Hardware::CPU.intel?
      url "https://github.com/dobbo-ca/graphify-rs/releases/download/v0.12.0/graphify-rs-v0.12.0-linux-amd64.tar.gz"
      sha256 "0000000000000000000000000000000000000000000000000000000000000000"
    end
  end

  conflicts_with "graphify-go", because: "both install a graphify binary"

  def install
    bin.install "graphify"
  end

  test do
    system "#{bin}/graphify", "version"
  end
end

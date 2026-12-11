class GraphifyRs < Formula
  desc "Turn a codebase into a queryable knowledge graph (Rust port of graphify-go)"
  homepage "https://github.com/dobbo-ca/graphify-rs"
  version "v0.3.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/dobbo-ca/graphify-rs/releases/download/v0.3.0/graphify-rs-v0.3.0-darwin-arm64.tar.gz"
      sha256 "db2637d08e904d5e3b0e2c0937872539bf1ab8267f02ed59ea61ed7ad94d66fd"
    end
    if Hardware::CPU.intel?
      url "https://github.com/dobbo-ca/graphify-rs/releases/download/v0.3.0/graphify-rs-v0.3.0-darwin-amd64.tar.gz"
      sha256 "91ad8894c39c99f81332f0a1da2bf8db72212c7f109f118af729cd4c086d0a90"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/dobbo-ca/graphify-rs/releases/download/v0.3.0/graphify-rs-v0.3.0-linux-arm64.tar.gz"
      sha256 "15a8bd9c8d1dc8a8d5a3fd73a464b8338400e683178dfa43f0be938bee8d9e23"
    end
    if Hardware::CPU.intel?
      url "https://github.com/dobbo-ca/graphify-rs/releases/download/v0.3.0/graphify-rs-v0.3.0-linux-amd64.tar.gz"
      sha256 "baad29d096ee5ba2bde3c24ea96c6b3e68d6b6a4d2d9c3a5c582d023030e022d"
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

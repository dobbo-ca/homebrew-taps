class GraphifyRs < Formula
  desc "Turn a codebase into a queryable knowledge graph (Rust port of graphify-go)"
  homepage "https://github.com/dobbo-ca/graphify-rs"
  version "v0.4.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/dobbo-ca/graphify-rs/releases/download/v0.4.0/graphify-rs-v0.4.0-darwin-arm64.tar.gz"
      sha256 "33970b84e83e779bdbe40c143c3a99a169e4d2c190e0e9aa4d4cbe57a669e49f"
    end
    if Hardware::CPU.intel?
      url "https://github.com/dobbo-ca/graphify-rs/releases/download/v0.4.0/graphify-rs-v0.4.0-darwin-amd64.tar.gz"
      sha256 "5b16477a8b8dd20def0b55507e3e35782c108c99236f7092915c2d6ee959c9aa"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/dobbo-ca/graphify-rs/releases/download/v0.4.0/graphify-rs-v0.4.0-linux-arm64.tar.gz"
      sha256 "fd75bbb0804e6d33a9b4a69dc1a7d2de012b6226b6efb876aa780e8262c30498"
    end
    if Hardware::CPU.intel?
      url "https://github.com/dobbo-ca/graphify-rs/releases/download/v0.4.0/graphify-rs-v0.4.0-linux-amd64.tar.gz"
      sha256 "4da712966225f723c8853c93e673b3f8e6a5fba9bf43aa07b8c2729a49be5281"
    end
  end

  def install
    bin.install "graphify"
  end

  test do
    system "#{bin}/graphify", "version"
  end
end

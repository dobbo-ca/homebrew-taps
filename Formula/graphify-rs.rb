class GraphifyRs < Formula
  desc "Turn a codebase into a queryable knowledge graph (Rust port of graphify-go)"
  homepage "https://github.com/dobbo-ca/graphify-rs"
  version "v0.1.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/dobbo-ca/graphify-rs/releases/download/v0.1.0/graphify-rs-v0.1.0-darwin-arm64.tar.gz"
      sha256 "b6787d48278e4830edd0ea7ae289e06a31c53a2597757863f34cde57c9b6b1ca"
    end
    if Hardware::CPU.intel?
      url "https://github.com/dobbo-ca/graphify-rs/releases/download/v0.1.0/graphify-rs-v0.1.0-darwin-amd64.tar.gz"
      sha256 "50640d7f272cfc5c0faae17a3e477a147e42902638a179e4cdcbf0c5b605a8ab"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/dobbo-ca/graphify-rs/releases/download/v0.1.0/graphify-rs-v0.1.0-linux-arm64.tar.gz"
      sha256 "d45b123805271c75b331629d71272ac8e89a0d8af359a9c553304bb8eaa51c46"
    end
    if Hardware::CPU.intel?
      url "https://github.com/dobbo-ca/graphify-rs/releases/download/v0.1.0/graphify-rs-v0.1.0-linux-amd64.tar.gz"
      sha256 "828ebd12992796810c4f6835131dd4d787a2b8b20cf08fead2504d79bc64ff12"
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

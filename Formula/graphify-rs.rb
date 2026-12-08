class GraphifyRs < Formula
  desc "Turn a codebase into a queryable knowledge graph (Rust port of graphify-go)"
  homepage "https://github.com/dobbo-ca/graphify-rs"
  version "v0.2.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/dobbo-ca/graphify-rs/releases/download/v0.2.0/graphify-rs-v0.2.0-darwin-arm64.tar.gz"
      sha256 "d90ae25f9594f9287a602d623d3ee5870ce62f83e007dca94a8a6d65e4a76e25"
    end
    if Hardware::CPU.intel?
      url "https://github.com/dobbo-ca/graphify-rs/releases/download/v0.2.0/graphify-rs-v0.2.0-darwin-amd64.tar.gz"
      sha256 "a97f3d7743274d60758c2c854d29bdd64b31ce41bdc4a6a6fb757e80892284cf"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/dobbo-ca/graphify-rs/releases/download/v0.2.0/graphify-rs-v0.2.0-linux-arm64.tar.gz"
      sha256 "21c34a58cd1bd852d2f88aac1074ed9bde932a4ca0927611162265fd86fd2b25"
    end
    if Hardware::CPU.intel?
      url "https://github.com/dobbo-ca/graphify-rs/releases/download/v0.2.0/graphify-rs-v0.2.0-linux-amd64.tar.gz"
      sha256 "8686381356ca3c82e8c29d58065e54452909cd31a61fbe810b76aaf7460eb879"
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

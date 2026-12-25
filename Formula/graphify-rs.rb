class GraphifyRs < Formula
  desc "Turn a codebase into a queryable knowledge graph (Rust port of graphify-go)"
  homepage "https://github.com/dobbo-ca/graphify-rs"
  version "v0.5.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/dobbo-ca/graphify-rs/releases/download/v0.5.0/graphify-rs-v0.5.0-darwin-arm64.tar.gz"
      sha256 "c8fd64a8f9cbd4a720124d832c17804a6364cfbc31bc0810f20b48858543bf62"
    end
    if Hardware::CPU.intel?
      url "https://github.com/dobbo-ca/graphify-rs/releases/download/v0.5.0/graphify-rs-v0.5.0-darwin-amd64.tar.gz"
      sha256 "3087e9afa0d69d9426a9769285cec4a286ebc2bb2f15b745592aa1573e23319f"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/dobbo-ca/graphify-rs/releases/download/v0.5.0/graphify-rs-v0.5.0-linux-arm64.tar.gz"
      sha256 "20205a0c0554e96a1babec98afc2fa11128c31bcc3885a640738dee6bb1f6783"
    end
    if Hardware::CPU.intel?
      url "https://github.com/dobbo-ca/graphify-rs/releases/download/v0.5.0/graphify-rs-v0.5.0-linux-amd64.tar.gz"
      sha256 "cd719e62141d4526df5f6543bad5bfc0e7e92094caab930c6a10b9a3addae017"
    end
  end

  def install
    bin.install "graphify"
  end

  test do
    system "#{bin}/graphify", "version"
  end
end

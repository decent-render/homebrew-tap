class Decent < Formula
  desc "Decent render network node — CLI and TUI over supervisor-core."
  homepage "https://decent-render.farm"
  version "0.0.17"
  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/decent-render/decent-render/releases/download/v0.0.17/decent-aarch64-apple-darwin.tar.xz"
    sha256 "bb935478377de2ddcbcf3da8a26f8e9af1727646f3d0c9dec0b2ce2b5de961d9"
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/decent-render/decent-render/releases/download/v0.0.17/decent-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "235e8bfc91e7c99967ef1cdd29bb70fe1a6f8edae41b7fb73f56179f6a1677e2"
    end
    if Hardware::CPU.intel?
      url "https://github.com/decent-render/decent-render/releases/download/v0.0.17/decent-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "f36d488dc3d78c9be8da496aa577f930f6af6705f554c9f2c7068131d429a082"
    end
  end
  license "Apache-2.0"

  BINARY_ALIASES = {
    "aarch64-apple-darwin":      {},
    "aarch64-unknown-linux-gnu": {},
    "x86_64-unknown-linux-gnu":  {},
  }.freeze

  def target_triple
    cpu = Hardware::CPU.arm? ? "aarch64" : "x86_64"
    os = OS.mac? ? "apple-darwin" : "unknown-linux-gnu"

    "#{cpu}-#{os}"
  end

  def install_binary_aliases!
    BINARY_ALIASES[target_triple.to_sym].each do |source, dests|
      dests.each do |dest|
        bin.install_symlink bin/source.to_s => dest
      end
    end
  end

  def install
    if OS.mac? && Hardware::CPU.arm?
      bin.install "decent"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "decent"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "decent"
    end

    install_binary_aliases!

    # Homebrew will automatically install these, so we don't need to do that
    doc_files = Dir["README.*", "readme.*", "LICENSE", "LICENSE.*", "CHANGELOG.*"]
    leftover_contents = Dir["*"] - doc_files

    # Install any leftover files in pkgshare; these are probably config or
    # sample files.
    pkgshare.install(*leftover_contents) unless leftover_contents.empty?
  end
end

class Decent < Formula
  desc "Decent render network node — CLI and TUI over supervisor-core."
  homepage "https://decent-render.farm"
  version "0.0.18"
  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/decent-render/decent-render/releases/download/v0.0.18/decent-aarch64-apple-darwin.tar.xz"
    sha256 "46b1fb34ec9a55634829373e444645c71c142a3d5aeb73f3bec796ec2fd6ef99"
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/decent-render/decent-render/releases/download/v0.0.18/decent-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "abead5bb3cfb17a3f262237a888cf7c428fff0fc1546fffc49fefb53f3572505"
    end
    if Hardware::CPU.intel?
      url "https://github.com/decent-render/decent-render/releases/download/v0.0.18/decent-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "c8d882bb1146055a09544572ca3ccd95512517197e5103892cd6758cb94ef8b3"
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

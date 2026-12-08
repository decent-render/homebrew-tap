class Decent < Formula
  desc "Decent render network node — CLI and TUI over supervisor-core."
  homepage "https://decent-render.farm"
  version "0.0.15"
  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/decent-render/decent-render/releases/download/v0.0.15/decent-aarch64-apple-darwin.tar.xz"
    sha256 "24a5bbc8b051140f0c0e215b4868d7ce3aa4a494a681d93f18754dddb065ca53"
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/decent-render/decent-render/releases/download/v0.0.15/decent-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "ff3ff6f763e138597b236b7dd2800d496ba7c1391afefd2ab56dc59423bf4df1"
    end
    if Hardware::CPU.intel?
      url "https://github.com/decent-render/decent-render/releases/download/v0.0.15/decent-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "8464e6551389727a6df4ec4fbb2ad9e91f9d8d1bc9766a27ae96f5399e988286"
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

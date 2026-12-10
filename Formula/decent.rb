class Decent < Formula
  desc "Decent render network node — CLI and TUI over supervisor-core."
  homepage "https://decent-render.farm"
  version "0.0.16"
  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/decent-render/decent-render/releases/download/v0.0.16/decent-aarch64-apple-darwin.tar.xz"
    sha256 "192dea263424e794aa33a15034e1db37e430ecdd49dcac19e54539b71226bbc9"
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/decent-render/decent-render/releases/download/v0.0.16/decent-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "d8297d05f07bf7c4bc79a7fa41680afa674e0c42d918795c27147ced4d92a380"
    end
    if Hardware::CPU.intel?
      url "https://github.com/decent-render/decent-render/releases/download/v0.0.16/decent-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "253b7aa72cc39f2dd07954c5e3778dcb0e395279789dc01fa839c54904a8847e"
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

class Decent < Formula
  desc "Decent render network node — CLI and TUI over supervisor-core."
  homepage "https://decent-render.farm"
  version "0.0.19"
  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/decent-render/decent-render/releases/download/v0.0.19/decent-aarch64-apple-darwin.tar.xz"
    sha256 "df600cdd219c715f9e1dfe4ac0c97754d60ab6a40658d36df770f45663c2056d"
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/decent-render/decent-render/releases/download/v0.0.19/decent-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "94551bf770919b3cdd050c07e77c225a76c1075f82bda98e4c9488c9d5c8da9a"
    end
    if Hardware::CPU.intel?
      url "https://github.com/decent-render/decent-render/releases/download/v0.0.19/decent-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "e2e3c113e443993ee89993e1c957c76d3b80fa547bbd2d79c30d5a06ad94a3d0"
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

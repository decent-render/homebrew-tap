class Decent < Formula
  desc "Decent render network node — CLI and TUI over supervisor-core."
  homepage "https://github.com/decent-render/decent-render"
  version "0.0.8"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/decent-render/decent-render/releases/download/v0.0.8/decent-aarch64-apple-darwin.tar.xz"
      sha256 "45f27c5b38dd624bb8338bcb3108666ff881d58d1322e7fbe5e336f38bae81e0"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/decent-render/decent-render/releases/download/v0.0.8/decent-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "9bf21db8607372c830d3629ded489988fea3f4738bca891cdfe910ac60e1ae73"
    end
    if Hardware::CPU.intel?
      url "https://github.com/decent-render/decent-render/releases/download/v0.0.8/decent-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "07f35f346e355e7f8b36006683fe13593cc016e272793a9bbf220a7e4b9db17b"
    end
  end
  license "Apache-2.0"

  BINARY_ALIASES = {
    "aarch64-apple-darwin": {},
    "aarch64-unknown-linux-gnu": {},
    "x86_64-unknown-linux-gnu": {}
  }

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

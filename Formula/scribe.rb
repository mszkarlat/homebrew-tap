class Scribe < Formula
  desc "A terminal markdown reader: glow-style rendering, framed code blocks, mermaid diagrams, live reload"
  homepage "https://github.com/mszkarlat/scribe"
  version "0.2.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/mszkarlat/scribe/releases/download/v0.2.0/scribe-aarch64-apple-darwin.tar.xz"
      sha256 "ae9c37be92e8bab5766eb975b7f1bc8772374d88cc41c5f34aeaeee4d8f7f1db"
    end
    if Hardware::CPU.intel?
      url "https://github.com/mszkarlat/scribe/releases/download/v0.2.0/scribe-x86_64-apple-darwin.tar.xz"
      sha256 "7ca9c7d1413f02395e658d8a1fafc5c5548e0c796d0cd32cc5555f15a3dd34b6"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/mszkarlat/scribe/releases/download/v0.2.0/scribe-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "8fd175f05511c21da3adc4a9f0f4aaf6af3852650543deaca3a841a99ddb67b2"
    end
    if Hardware::CPU.intel?
      url "https://github.com/mszkarlat/scribe/releases/download/v0.2.0/scribe-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "028bb72e47f807819bd32643cd0c1caa8b790f134ec605db3dc73731f654901f"
    end
  end
  license "MIT"

  BINARY_ALIASES = {
    "aarch64-apple-darwin":      {},
    "aarch64-unknown-linux-gnu": {},
    "x86_64-apple-darwin":       {},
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
      bin.install "scribe"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "scribe"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "scribe"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "scribe"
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

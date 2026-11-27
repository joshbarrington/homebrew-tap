class Jumar < Formula
  desc "Manage git worktrees by editing them as a text buffer."
  homepage "https://github.com/joshbarrington/jumar"
  version "0.2.1"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/joshbarrington/jumar/releases/download/v0.2.1/jumar-aarch64-apple-darwin.tar.xz"
      sha256 "64164c5413e6d3dfff27c0846e8cc36c5640a6e38ab5b2d8ef80b5ec0fb1d085"
    end
    if Hardware::CPU.intel?
      url "https://github.com/joshbarrington/jumar/releases/download/v0.2.1/jumar-x86_64-apple-darwin.tar.xz"
      sha256 "31abad2e5071f98816a72de52b742bffe93c5fb7a25d668fd309513aa6f8f1ab"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/joshbarrington/jumar/releases/download/v0.2.1/jumar-aarch64-unknown-linux-musl.tar.xz"
      sha256 "28dc109b7c4490f3b752f2d5e12d1cd29853ab0a9bbde949fa1e63c1f38ecd56"
    end
    if Hardware::CPU.intel?
      url "https://github.com/joshbarrington/jumar/releases/download/v0.2.1/jumar-x86_64-unknown-linux-musl.tar.xz"
      sha256 "d592d3ca368dba7ec6876fa76848b2abd2c2d364aad34e243625685a1856a2ab"
    end
  end
  license "MIT"

  BINARY_ALIASES = {
    "aarch64-apple-darwin":               {},
    "aarch64-unknown-linux-gnu":          {},
    "aarch64-unknown-linux-musl-dynamic": {},
    "aarch64-unknown-linux-musl-static":  {},
    "x86_64-apple-darwin":                {},
    "x86_64-unknown-linux-gnu":           {},
    "x86_64-unknown-linux-musl-dynamic":  {},
    "x86_64-unknown-linux-musl-static":   {},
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
      bin.install "jumar"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "jumar"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "jumar"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "jumar"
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

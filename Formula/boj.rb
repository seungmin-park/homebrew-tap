class Boj < Formula
  desc "문제 번호 하나로 백준 예제를 받고 바로 채점하는 CLI"
  homepage "https://github.com/seungmin-park/boj-cli"
  version "0.2.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/seungmin-park/boj-cli/releases/download/v0.2.0/boj-aarch64-apple-darwin.tar.xz"
      sha256 "8d8bad6676dc2d56061c741fed12d2a9f0aa6cd5ff87f6ee2af9ad08d08f4f45"
    end
    if Hardware::CPU.intel?
      url "https://github.com/seungmin-park/boj-cli/releases/download/v0.2.0/boj-x86_64-apple-darwin.tar.xz"
      sha256 "9a07dfa7b7d17520d6876ff437b61620dc558b33c6bea8db95c3846c110fd3aa"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/seungmin-park/boj-cli/releases/download/v0.2.0/boj-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "342b3322ccc637f55e809d0b08b2066fbcd08f0a27f0dbf5c6e4821134057123"
    end
    if Hardware::CPU.intel?
      url "https://github.com/seungmin-park/boj-cli/releases/download/v0.2.0/boj-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "386a367b29f75d465deaea653a41cae87d4de3afb51d1f7270fb76c82de7d386"
    end
  end
  license any_of: ["MIT", "Apache-2.0"]

  BINARY_ALIASES = {
    "aarch64-apple-darwin": {},
    "aarch64-unknown-linux-gnu": {},
    "x86_64-apple-darwin": {},
    "x86_64-pc-windows-gnu": {},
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
      bin.install "boj"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "boj"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "boj"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "boj"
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

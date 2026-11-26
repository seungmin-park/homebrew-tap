class Boj < Formula
  desc "문제 번호 하나로 백준 예제를 받고 바로 채점하는 CLI"
  homepage "https://github.com/seungmin-park/boj-cli"
  version "0.1.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/seungmin-park/boj-cli/releases/download/v0.1.0/boj-aarch64-apple-darwin.tar.xz"
      sha256 "2b8bc74bb89e55f825f6d742e26fade455ece808fc7fcd79183308344a2c93ac"
    end
    if Hardware::CPU.intel?
      url "https://github.com/seungmin-park/boj-cli/releases/download/v0.1.0/boj-x86_64-apple-darwin.tar.xz"
      sha256 "75809810961f6678d4a29fa781a727b8741a01918e1dd23c0f656b0e39e1709d"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/seungmin-park/boj-cli/releases/download/v0.1.0/boj-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "fea8ae25b79ae2e5e201fa0712e517cd2e9d24c17983abc0b7ebbbe605ba1cb1"
    end
    if Hardware::CPU.intel?
      url "https://github.com/seungmin-park/boj-cli/releases/download/v0.1.0/boj-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "240d000139b1a3da0689da3276199270bcd218270d6dc5576d1daf1316b152db"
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

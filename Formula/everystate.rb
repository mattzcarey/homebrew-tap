class Everystate < Formula
  desc "TLA+ model checker with a TLC-compatible command-line"
  homepage "https://github.com/mattzcarey/everystate"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/mattzcarey/everystate/releases/download/v0.4.11/everystate-darwin-arm64.tar.gz"
      sha256 "1edffffbd1c8f13681ac89d3d8d1a2c7041c2fb9d3a14fd0704490fe646de0f4"
    end
    on_intel do
      url "https://github.com/mattzcarey/everystate/releases/download/v0.4.11/everystate-darwin-x64.tar.gz"
      sha256 "470f13609e6b89716bd72248388c04770683e3fc3b62a91cc0ff3f0fd77d4bac"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mattzcarey/everystate/releases/download/v0.4.11/everystate-linux-arm64.tar.gz"
      sha256 "3cb91e2fd938043c5e9df2e611dad348302954aeb7cfe9009d596529b545e8fa"
    end
    on_intel do
      url "https://github.com/mattzcarey/everystate/releases/download/v0.4.11/everystate-linux-x64.tar.gz"
      sha256 "8483cfdd43670723e1870e1354e56918933f12099a33d9c73d5ba1421383cdd5"
    end
  end

  def install
    chmod 0755, "everystate"
    bin.install "everystate"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/everystate --version")
  end
end

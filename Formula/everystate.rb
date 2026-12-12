class Everystate < Formula
  desc "TLA+ model checker with a TLC-compatible command-line"
  homepage "https://github.com/mattzcarey/everystate"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/mattzcarey/everystate/releases/download/v0.4.10/everystate-darwin-arm64.tar.gz"
      sha256 "49fc985b57519767d215a3a6a1857dbdc64f7ff3606047bafd3119fa137d85be"
    end
    on_intel do
      url "https://github.com/mattzcarey/everystate/releases/download/v0.4.10/everystate-darwin-x64.tar.gz"
      sha256 "6f63286331b50f2ef26dd2992630a70881d96e1e8e5888bc47e444233ddb6a44"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mattzcarey/everystate/releases/download/v0.4.10/everystate-linux-arm64.tar.gz"
      sha256 "8d1e8e41be7537df7f11b05220f0ca3c56313c90edbc6ce880fbe52d4470534d"
    end
    on_intel do
      url "https://github.com/mattzcarey/everystate/releases/download/v0.4.10/everystate-linux-x64.tar.gz"
      sha256 "dc5ec6b556e91ddfd7e72783bb2e5e872f54c73b5412e0f37cf542e7494a951c"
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

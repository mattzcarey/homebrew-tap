class Everystate < Formula
  desc "TLA+ model checker with a TLC-compatible command-line"
  homepage "https://github.com/mattzcarey/everystate"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/mattzcarey/everystate/releases/download/v0.4.6/everystate-darwin-arm64.tar.gz"
      sha256 "2a2d6dbc216a694699d295b882d2448d16b4dcf11b97da4ed2f2d35c09991bc4"
    end
    on_intel do
      url "https://github.com/mattzcarey/everystate/releases/download/v0.4.6/everystate-darwin-x64.tar.gz"
      sha256 "1f59512d078e848a1b706e5853e153270e7e1b594d8f54e2320dec29618bedac"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mattzcarey/everystate/releases/download/v0.4.6/everystate-linux-arm64.tar.gz"
      sha256 "e659464dd94eb3176a2406ade913e3ee70b04c70a509f089d884996189fb1534"
    end
    on_intel do
      url "https://github.com/mattzcarey/everystate/releases/download/v0.4.6/everystate-linux-x64.tar.gz"
      sha256 "aa98e9503c5f44e75746a0cbe6521a17f1f31537fef62820beb4550db4d12c9f"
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

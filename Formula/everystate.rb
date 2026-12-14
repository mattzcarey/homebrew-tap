class Everystate < Formula
  desc "TLA+ model checker with a TLC-compatible command-line"
  homepage "https://github.com/mattzcarey/everystate"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/mattzcarey/everystate/releases/download/v0.4.12/everystate-darwin-arm64.tar.gz"
      sha256 "9cc917ad19df23575dd419dd0464e829daccf402b7f0738b4268e8b853ea3044"
    end
    on_intel do
      url "https://github.com/mattzcarey/everystate/releases/download/v0.4.12/everystate-darwin-x64.tar.gz"
      sha256 "6287b2f4cdad065ee08dca38f306860d861295671a2ba15527103b34367d6bf4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mattzcarey/everystate/releases/download/v0.4.12/everystate-linux-arm64.tar.gz"
      sha256 "9315d21e45ee131f6e49b9ab95efa9aa099189cbc63d3957d6e98463b548c1a2"
    end
    on_intel do
      url "https://github.com/mattzcarey/everystate/releases/download/v0.4.12/everystate-linux-x64.tar.gz"
      sha256 "31bbdb3ccccd7da2bcdcd1c2c76cce58bbf68b64ffe33a5deaa34c038f0795e1"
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

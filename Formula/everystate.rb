class Everystate < Formula
  desc "TLA+ model checker with a TLC-compatible command-line"
  homepage "https://github.com/mattzcarey/everystate"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/mattzcarey/everystate/releases/download/v0.4.9/everystate-darwin-arm64.tar.gz"
      sha256 "8de0e7b50f270575f4e943e5fc699b2a8af81b1739d7d9db7860f94862767374"
    end
    on_intel do
      url "https://github.com/mattzcarey/everystate/releases/download/v0.4.9/everystate-darwin-x64.tar.gz"
      sha256 "17526fa114bdbb9557fd068e954d31cea1410e0b852158c86ce7aeabaf1aa681"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mattzcarey/everystate/releases/download/v0.4.9/everystate-linux-arm64.tar.gz"
      sha256 "0471586fd2162d4d763ce5e08129425b7de50fd64b3bac965f8e76c3af06551f"
    end
    on_intel do
      url "https://github.com/mattzcarey/everystate/releases/download/v0.4.9/everystate-linux-x64.tar.gz"
      sha256 "20ccc0e383b3b56ebd3e83983f0158349224932aad025fa89517af564a254a93"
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

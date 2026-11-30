class Everystate < Formula
  desc "TLA+ model checker with a TLC-compatible command-line"
  homepage "https://github.com/mattzcarey/everystate"
  version "0.4.5"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/mattzcarey/everystate/releases/download/v0.4.5/everystate-darwin-arm64.tar.gz"
      sha256 "025263972416360c145ff7d4e87472dcf2aab0400207960759390694ba5b43b5"
    end
    on_intel do
      url "https://github.com/mattzcarey/everystate/releases/download/v0.4.5/everystate-darwin-x64.tar.gz"
      sha256 "b1300d48e24623a410a4c144955585a786f42f8d47d8cfd3385f734c19e12247"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mattzcarey/everystate/releases/download/v0.4.5/everystate-linux-arm64.tar.gz"
      sha256 "c7a1c6f54156ef8c227879d641755634f8db1a8f1a8ca277f62451eaa2ee27d4"
    end
    on_intel do
      url "https://github.com/mattzcarey/everystate/releases/download/v0.4.5/everystate-linux-x64.tar.gz"
      sha256 "26efd4996b7a85a29fa0d5e09187f8ff89adf6f26c3566d345b4dfbcb502690a"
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

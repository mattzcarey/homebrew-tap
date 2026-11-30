class Everystate < Formula
  desc "TLA+ model checker with a TLC-compatible command-line"
  homepage "https://github.com/mattzcarey/everystate"
  version "0.4.4"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/mattzcarey/everystate/releases/download/v0.4.4/everystate-darwin-arm64.tar.gz"
      sha256 "c006d0732ae9929e4253eaa4447bf23700da78c82ff3cf6ab8d6aca48a8b727f"
    end
    on_intel do
      url "https://github.com/mattzcarey/everystate/releases/download/v0.4.4/everystate-darwin-x64.tar.gz"
      sha256 "22ca9b9f5c41c5cdbd02ea6a85a8bfb5fb712766139fe6db294b88ed1ca3b9e4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mattzcarey/everystate/releases/download/v0.4.4/everystate-linux-arm64.tar.gz"
      sha256 "830b8e47b3406952ae3703471b7a941b259d63fda573f99ea30a76c68b086841"
    end
    on_intel do
      url "https://github.com/mattzcarey/everystate/releases/download/v0.4.4/everystate-linux-x64.tar.gz"
      sha256 "ab35d68842a6a3886d3885227080ecd54101d225e561c01891c6e4b2d6ba5fa0"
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

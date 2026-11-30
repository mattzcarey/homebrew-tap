class Everystate < Formula
  desc "TLA+ model checker with a TLC-compatible command-line"
  homepage "https://github.com/mattzcarey/everystate"
  version "0.4.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/mattzcarey/everystate/releases/download/v0.4.3/everystate-darwin-arm64.tar.gz"
      sha256 "0e66f2306b6160ca1460a8948db09131a993fa841cdd7e383569e2cbedf5933c"
    end
    on_intel do
      url "https://github.com/mattzcarey/everystate/releases/download/v0.4.3/everystate-darwin-x64.tar.gz"
      sha256 "67873728983683c5baf6c092eb71647e25b68b1d6fa8860b7684ba318be1dfcc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mattzcarey/everystate/releases/download/v0.4.3/everystate-linux-arm64.tar.gz"
      sha256 "563d074b2cc78e8f807742263ddba347a5b2e605d574f48cfd3674aaca6d4d05"
    end
    on_intel do
      url "https://github.com/mattzcarey/everystate/releases/download/v0.4.3/everystate-linux-x64.tar.gz"
      sha256 "26161aee384d53a5872574161ca1c841bc5609143b5cc676a7b37443fbafa28d"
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

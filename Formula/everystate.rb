class Everystate < Formula
  desc "TLA+ model checker with a TLC-compatible command-line"
  homepage "https://github.com/mattzcarey/everystate"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/mattzcarey/everystate/releases/download/v0.4.13/everystate-darwin-arm64.tar.gz"
      sha256 "007c7ecf51531580a227f0f8521ed36103b04bd64941be615057389d8305fb40"
    end
    on_intel do
      url "https://github.com/mattzcarey/everystate/releases/download/v0.4.13/everystate-darwin-x64.tar.gz"
      sha256 "e6eea418ad3e926ff9e45f1d95915716656205ae026ac507a4f1b4ed2110d7d9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mattzcarey/everystate/releases/download/v0.4.13/everystate-linux-arm64.tar.gz"
      sha256 "932de13ec3686c40b46abca388408d61f9de7dba7a893144565ea3f658e16231"
    end
    on_intel do
      url "https://github.com/mattzcarey/everystate/releases/download/v0.4.13/everystate-linux-x64.tar.gz"
      sha256 "5eed54097e679e41b8e669b2b701eaf6c9b56167fd51589d611f8330968f9691"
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

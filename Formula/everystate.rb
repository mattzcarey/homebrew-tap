class Everystate < Formula
  desc "TLA+ model checker with a TLC-compatible command-line"
  homepage "https://github.com/mattzcarey/everystate"
  version "0.4.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/mattzcarey/everystate/releases/download/v0.4.2/everystate-darwin-arm64.tar.gz"
      sha256 "9e8be01eb94b926ee52e30db17c38bf9af74148e1fabb8dc97913e8500277937"
    end
    on_intel do
      url "https://github.com/mattzcarey/everystate/releases/download/v0.4.2/everystate-darwin-x64.tar.gz"
      sha256 "e8737148b168b3a632cc63c4f12019c91d4413beab9110fdeeb4b3b49d19ed9f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mattzcarey/everystate/releases/download/v0.4.2/everystate-linux-arm64.tar.gz"
      sha256 "f8b6caf3cf54a403d28b736fadc0c37669d2d464cdce6c264700e53ce0c823ca"
    end
    on_intel do
      url "https://github.com/mattzcarey/everystate/releases/download/v0.4.2/everystate-linux-x64.tar.gz"
      sha256 "3235228424c786aff28896a7c96f3ffb3656394f67a0a0b563d59b0a5a0570a5"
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

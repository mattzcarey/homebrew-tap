class Everystate < Formula
  desc "TLA+ model checker with a TLC-compatible command-line"
  homepage "https://github.com/mattzcarey/everystate"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/mattzcarey/everystate/releases/download/v0.4.8/everystate-darwin-arm64.tar.gz"
      sha256 "795b1bbfd61773ea2bad1a3a33981d2b50dd4dc5059d99b77b96e2794a72f405"
    end
    on_intel do
      url "https://github.com/mattzcarey/everystate/releases/download/v0.4.8/everystate-darwin-x64.tar.gz"
      sha256 "10a46d9b3184844bda9c575afe18610411636bc8301f457d1dd468e8dcef7cb5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mattzcarey/everystate/releases/download/v0.4.8/everystate-linux-arm64.tar.gz"
      sha256 "97b51131db057a8a34858e96e6bf8dbf17af3be4e11142df4f0cfa9efbc61f2a"
    end
    on_intel do
      url "https://github.com/mattzcarey/everystate/releases/download/v0.4.8/everystate-linux-x64.tar.gz"
      sha256 "2aaa46766b46a3e37eb42434472c6d3e88c43f4955090db40a4e18dcc968767d"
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

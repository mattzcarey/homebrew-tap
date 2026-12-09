class Everystate < Formula
  desc "TLA+ model checker with a TLC-compatible command-line"
  homepage "https://github.com/mattzcarey/everystate"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/mattzcarey/everystate/releases/download/v0.4.7/everystate-darwin-arm64.tar.gz"
      sha256 "7f8a026904c1bb12d1425da57b430bff24dfcb348c52fb334ef658385ee7b14e"
    end
    on_intel do
      url "https://github.com/mattzcarey/everystate/releases/download/v0.4.7/everystate-darwin-x64.tar.gz"
      sha256 "d2b121209a91150f168e27387b7caff82658330a191e3d23e261cd9da89b50fd"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mattzcarey/everystate/releases/download/v0.4.7/everystate-linux-arm64.tar.gz"
      sha256 "cf58ad9d39c49acbc37adaf36add8d16150a9efe3ca9877b2de49e329083b0a2"
    end
    on_intel do
      url "https://github.com/mattzcarey/everystate/releases/download/v0.4.7/everystate-linux-x64.tar.gz"
      sha256 "9883dedcbb1ce99ae72fdd20506be8256c44bc1e435fae6d226da32db994d18e"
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

class Rcode < Formula
  desc "Small and fast terminal code editor"
  homepage "https://github.com/erdemm1020/rcode"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/erdemm1020/rcode/releases/download/v0.1.0/rcode-v0.1.0-aarch64-apple-darwin.tar.gz"
      sha256 "bb7e6ac7020c22c501b892b6b0d1a6aaa4ead16cde9c3a49e095eb1d4a7e00ea"
    end

    on_intel do
      url "https://github.com/erdemm1020/rcode/releases/download/v0.1.0/rcode-v0.1.0-x86_64-apple-darwin.tar.gz"
      sha256 "a7dd7c852bb52b095e2da0bcf0a7f1768b8c190d0a56e98983baf554a8cb459a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/erdemm1020/rcode/releases/download/v0.1.0/rcode-v0.1.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "71a90342921e4a390dce6911c3b8b3d9c6525664bfa0759c4c68a80c8c114d93"
    end

    on_intel do
      url "https://github.com/erdemm1020/rcode/releases/download/v0.1.0/rcode-v0.1.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "baf99d75b0cb68753fd065238c9f6efe7e24307f8e2cfdc0ee9b44b13784fec9"
    end
  end

  def install
    bin.install "rcode"
    pkgshare.install "config.example.toml"
    doc.install "THIRD-PARTY-LICENSES.txt"
  end

  test do
    assert_match "rcode #{version}", shell_output("#{bin}/rcode --version")
  end
end

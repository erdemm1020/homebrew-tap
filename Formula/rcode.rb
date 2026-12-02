class Rcode < Formula
  desc "Small and fast terminal code editor"
  homepage "https://github.com/erdemm1020/rcode"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/erdemm1020/rcode/releases/download/v0.2.0/rcode-v0.2.0-aarch64-apple-darwin.tar.gz"
      sha256 "0923ebb586f844be65f3ba7c97e3a94888a27fd5f6d18d530f81abfd80d14638"
    end

    on_intel do
      url "https://github.com/erdemm1020/rcode/releases/download/v0.2.0/rcode-v0.2.0-x86_64-apple-darwin.tar.gz"
      sha256 "3b42f8b939b07d0e9c338eb5fa52b3540863f21d5e14e82390ba8593d2c7a1c5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/erdemm1020/rcode/releases/download/v0.2.0/rcode-v0.2.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "0ad3d19e7875b12fff6891b0dcf02e93040283aa4a24db1ac7c4dcc116a91a90"
    end

    on_intel do
      url "https://github.com/erdemm1020/rcode/releases/download/v0.2.0/rcode-v0.2.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "6a140dca778784b8a58728ad05d8ec7f953194ed852327712dd62d1b94d1520f"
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

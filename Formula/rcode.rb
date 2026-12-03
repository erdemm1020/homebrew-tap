class Rcode < Formula
  desc "Small and fast terminal code editor"
  homepage "https://github.com/erdemm1020/rcode"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/erdemm1020/rcode/releases/download/v0.3.0/rcode-v0.3.0-aarch64-apple-darwin.tar.gz"
      sha256 "36233ba626a187a2ada292e9086aad9ebeeb31681ffcc64bbc95007c6d8c4cfd"
    end

    on_intel do
      url "https://github.com/erdemm1020/rcode/releases/download/v0.3.0/rcode-v0.3.0-x86_64-apple-darwin.tar.gz"
      sha256 "c4d88278b6ecc7c5e47a8ce4b6fe1332ccca2886f1df40ec978d1709a6df5643"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/erdemm1020/rcode/releases/download/v0.3.0/rcode-v0.3.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "45328fa2405ac5d17e640f191210b9bf15ea01e2fe6fc80b6081c398f3f76284"
    end

    on_intel do
      url "https://github.com/erdemm1020/rcode/releases/download/v0.3.0/rcode-v0.3.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "dcb52b079d9f50694e97d0fbec1e5285b3c059adad16938ce276d4273a91a414"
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

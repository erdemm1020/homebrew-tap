class Rcode < Formula
  desc "Small and fast terminal code editor"
  homepage "https://github.com/erdemm1020/rcode"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/erdemm1020/rcode/releases/download/v0.4.0/rcode-v0.4.0-aarch64-apple-darwin.tar.gz"
      sha256 "672753a761469ab5377af9db5a081ebe62e0e40eadeeabd3ef48fbaae45af3d0"
    end

    on_intel do
      url "https://github.com/erdemm1020/rcode/releases/download/v0.4.0/rcode-v0.4.0-x86_64-apple-darwin.tar.gz"
      sha256 "e38a2776237bb2a3e071e28788579e627a150eb69126734cec6661e288d4d20e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/erdemm1020/rcode/releases/download/v0.4.0/rcode-v0.4.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "6c8dffc6ddbaab9f9f6106403a46cee049ad82652b46c65e659b60cd5885f4da"
    end

    on_intel do
      url "https://github.com/erdemm1020/rcode/releases/download/v0.4.0/rcode-v0.4.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "6868670c686e67f3742889dd3fe5e3105506d686eeb0477ed9fd99f3fd872321"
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

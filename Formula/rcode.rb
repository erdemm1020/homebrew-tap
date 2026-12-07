class Rcode < Formula
  desc "Small and fast terminal code editor"
  homepage "https://github.com/erdemm1020/rcode"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/erdemm1020/rcode/releases/download/v0.6.0/rcode-v0.6.0-aarch64-apple-darwin.tar.gz"
      sha256 "b3981920bcd2dbfc3052fc93e9a4b0d71ab64fd5a48fbcc62d0b603c0d9193c1"
    end

    on_intel do
      url "https://github.com/erdemm1020/rcode/releases/download/v0.6.0/rcode-v0.6.0-x86_64-apple-darwin.tar.gz"
      sha256 "08900044ed1eabbc769f8496786729977e51e5f458077be6d6d176716d58d893"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/erdemm1020/rcode/releases/download/v0.6.0/rcode-v0.6.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "2d68693ca008ce2e898e638d71ba417fd37229bb7037fc63445e926905da1313"
    end

    on_intel do
      url "https://github.com/erdemm1020/rcode/releases/download/v0.6.0/rcode-v0.6.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "18f9af3e43a2ae738777bd924a185aa424af909aa3b440d41760badd24ffbb90"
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

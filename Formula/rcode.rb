class Rcode < Formula
  desc "Small and fast terminal code editor"
  homepage "https://github.com/erdemm1020/rcode"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/erdemm1020/rcode/releases/download/v0.5.0/rcode-v0.5.0-aarch64-apple-darwin.tar.gz"
      sha256 "c2b711e5980b93bf04c35f71c2ebdf0e9a536599070e6d7c8de8c29924417773"
    end

    on_intel do
      url "https://github.com/erdemm1020/rcode/releases/download/v0.5.0/rcode-v0.5.0-x86_64-apple-darwin.tar.gz"
      sha256 "e2492b85e2c0efeeda9101729a3c6c2a7ab4b1b950e2822d57d5c9c7832ad294"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/erdemm1020/rcode/releases/download/v0.5.0/rcode-v0.5.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "165152b8ad1adb8ed2a1af46486ab0eec27ab1986e56f9fa88e7f6908335ff59"
    end

    on_intel do
      url "https://github.com/erdemm1020/rcode/releases/download/v0.5.0/rcode-v0.5.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "6ed2823ac0cf57d5003152e35a4cf421ae5b7081545850252c05ffb77357db37"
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

class Mpx < Formula
  desc "Simple, performant process and stream multiplexer in Rust"
  homepage "https://github.com/casonadams/mpx"
  version "0.6.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/casonadams/mpx/releases/download/v0.6.0/mpx-0.6.0-aarch64-apple-darwin.tar.gz"
      sha256 "f1aae5ec7afbe00c6cc407cee483cd1b9b0d8c23e20eeb46d87aba040abb10c0"
    end

    on_intel do
      url "https://github.com/casonadams/mpx/releases/download/v0.6.0/mpx-0.6.0-x86_64-apple-darwin.tar.gz"
      sha256 "4c573797fbd0b476e031e18657e88316f551a760b924e42cef60f6eac178e588"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/casonadams/mpx/releases/download/v0.6.0/mpx-0.6.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b15963738b6569bd2055bebc046e92f7c160ccd00ad3a331bbe6184c99c3fd3d"
    end

    on_intel do
      url "https://github.com/casonadams/mpx/releases/download/v0.6.0/mpx-0.6.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "0cf23d2409f4966684cbf8a14cb1486ba143ad0995cbfc570e84ced284ce83f3"
    end
  end

  def install
    bin.install "mpx"
  end

  test do
    assert_match "mpx #{version}", shell_output("#{bin}/mpx --version")
  end
end

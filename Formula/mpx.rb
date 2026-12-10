class Mpx < Formula
  desc "Simple, performant process and stream multiplexer in Rust"
  homepage "https://github.com/casonadams/mpx"
  version "0.4.1"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/casonadams/mpx/releases/download/v0.4.1/mpx-0.4.1-aarch64-apple-darwin.tar.gz"
      sha256 "1d0f0092164d5df92e8863622888a17c515fe71d46fbb1501ae20c46394aa7f0"
    else
      url "https://github.com/casonadams/mpx/releases/download/v0.4.1/mpx-0.4.1-x86_64-apple-darwin.tar.gz"
      sha256 "d2527cdb39f0c0a01fcf3c4a27662f7d00e0194c206ff347c3e7e2e3880f9f87"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/casonadams/mpx/releases/download/v0.4.1/mpx-0.4.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "82c5db844f0fbc6bb4d4b52d1a793bcbbf3b639ad2ebc5e3187c1bc5bd9a39e3"
    else
      url "https://github.com/casonadams/mpx/releases/download/v0.4.1/mpx-0.4.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "9e710caa91d90b401cb474605201b56837b495dd5c5a1f75ebeb0d6a49dfe940"
    end
  end

  def install
    bin.install "mpx"
  end

  test do
    assert_match "mpx #{version}", shell_output("#{bin}/mpx --version")
  end
end

class Mpx < Formula
  desc "Simple, performant process and stream multiplexer in Rust"
  homepage "https://github.com/casonadams/mpx"
  version "0.5.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/casonadams/mpx/releases/download/v0.5.0/mpx-0.5.0-aarch64-apple-darwin.tar.gz"
      sha256 "2a182314a57680141271ddfcc926b6c9b8891b8affe6ae1c51e637e4e06cf6d4"
    end

    on_intel do
      url "https://github.com/casonadams/mpx/releases/download/v0.5.0/mpx-0.5.0-x86_64-apple-darwin.tar.gz"
      sha256 "7acbf63a50634e8bb92dcfe53b5676c111cc2ce50d266f97f673748ea9be1dc6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/casonadams/mpx/releases/download/v0.5.0/mpx-0.5.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "43d810b1b3c778b373003c5d7b3004bb8140a46bf21fb965d44db3d2a8aa0da8"
    end

    on_intel do
      url "https://github.com/casonadams/mpx/releases/download/v0.5.0/mpx-0.5.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "76909f7fec7f02adc33214ddd8a209cbe64d3d904d68a12d1083f4aa527e120c"
    end
  end

  def install
    bin.install "mpx"
  end

  test do
    assert_match "mpx #{version}", shell_output("#{bin}/mpx --version")
  end
end

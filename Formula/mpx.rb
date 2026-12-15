class Mpx < Formula
  desc "Simple, performant process and stream multiplexer in Rust"
  homepage "https://github.com/casonadams/mpx"
  version "0.5.0"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/casonadams/mpx/releases/download/v0.5.0/mpx-0.5.0-aarch64-apple-darwin.tar.gz"
      sha256 "2a182314a57680141271ddfcc926b6c9b8891b8affe6ae1c51e637e4e06cf6d4
81804ae10e05ce8995fcac39e869b8d8bf4f153d79dd9eab9b1c443b2d1f63b3
f051bdb7282210063e0769e6a0b80ad5e2ca80c5b2db93e59410a5c8971703cd"
    else
      url "https://github.com/casonadams/mpx/releases/download/v0.5.0/mpx-0.5.0-x86_64-apple-darwin.tar.gz"
      sha256 "7acbf63a50634e8bb92dcfe53b5676c111cc2ce50d266f97f673748ea9be1dc6
5821d49f4142acf73ca8dda7106f621036786db9179aef47b77ccd865eeb5f55
08ea3839aee68aaf25458e67d655e5d843e266024fe99d02f068913d2945fab5"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/casonadams/mpx/releases/download/v0.5.0/mpx-0.5.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "43d810b1b3c778b373003c5d7b3004bb8140a46bf21fb965d44db3d2a8aa0da8
5adb444b1ff7a9c26366b629e9a9d523770894f97837c962220af8aea1a48312
8711ee259857c45159e38440e4b1da8e73b5421b55160327d9a14980ad46e904"
    else
      url "https://github.com/casonadams/mpx/releases/download/v0.5.0/mpx-0.5.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "76909f7fec7f02adc33214ddd8a209cbe64d3d904d68a12d1083f4aa527e120c
90563ef9c8a8c3310c481ae5f50919f66bb031001e73aac14359519e58069604
1164faba691195775583cd51a28570c69cded17f4180a82bf19cecbee15d1b12"
    end
  end

  def install
    bin.install "mpx"
  end

  test do
    assert_match "mpx #{version}", shell_output("#{bin}/mpx --version")
  end
end

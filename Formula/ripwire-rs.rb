class RipwireRs < Formula
  desc "High-throughput agent context router and deterministic static analysis engine"
  homepage "https://github.com/casonadams/ripwire-rs"
  version "0.7.7"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/casonadams/ripwire-rs/releases/download/v0.7.7/ripwire-rs-0.7.7-aarch64-apple-darwin.tar.gz"
      sha256 "98a68aac1c235f0fed34d7b6ffb9b00a2a7bc4e52200745987304946ef17a501"
    else
      url "https://github.com/casonadams/ripwire-rs/releases/download/v0.7.7/ripwire-rs-0.7.7-x86_64-apple-darwin.tar.gz"
      sha256 "2ef95c1c0cf2dc06630cb7b4999ca1a4c7a90b2314c0a4f59f3d9edc9996f5c0"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/casonadams/ripwire-rs/releases/download/v0.7.7/ripwire-rs-0.7.7-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "c85c1f7bd2463a4bbe499bfc957a7e67940a0ca950c41ca2d217b989f318fd00"
    else
      url "https://github.com/casonadams/ripwire-rs/releases/download/v0.7.7/ripwire-rs-0.7.7-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "7dc88ecd16a7d37cd34ceeac6cf97af91168894036198f6325bad241126ac626"
    end
  end

  def install
    bin.install "ripwire-rs"
    bin.install_symlink "ripwire-rs" => "rw"
    if File.exist?("ripwire-rs.1")
      man1.install "ripwire-rs.1"
      man1.install_symlink "ripwire-rs.1" => "rw.1"
    end
  end

  test do
    assert_match "ripwire-rs #{version}", shell_output("#{bin}/ripwire-rs --version")
  end
end

class RipwireRs < Formula
  desc "High-throughput agent context router and deterministic static analysis engine"
  homepage "https://github.com/casonadams/ripwire-rs"
  version "0.7.5"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/casonadams/ripwire-rs/releases/download/v0.7.5/ripwire-rs-0.7.5-aarch64-apple-darwin.tar.gz"
      sha256 "8640f9f4e7dc9fa12555ab06a62bbd85e5b58afe521b4c3047bb5e227f79817b"
    else
      url "https://github.com/casonadams/ripwire-rs/releases/download/v0.7.5/ripwire-rs-0.7.5-x86_64-apple-darwin.tar.gz"
      sha256 "ab93589071569bed789d813fcd2ef0ea4074eb36e900723f39b237ce0a3febe5"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/casonadams/ripwire-rs/releases/download/v0.7.5/ripwire-rs-0.7.5-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a36b902e079e281748b78ebd542aa2c99447a6f5388dda543d8e2d1e00e776a8"
    else
      url "https://github.com/casonadams/ripwire-rs/releases/download/v0.7.5/ripwire-rs-0.7.5-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "44addb4d847d5c939a89d795e5e799d873138ed4eef6a8ee46092cc15f9af3af"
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

class RipwireRs < Formula
  desc "High-throughput agent context router and deterministic static analysis engine"
  homepage "https://github.com/casonadams/ripwire-rs"
  version "0.7.3"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/casonadams/ripwire-rs/releases/download/v0.7.3/ripwire-rs-0.7.3-aarch64-apple-darwin.tar.gz"
      sha256 "b2818e49a69faed46a1ff61e643683e6115591ffab090eb66a00de9c4cb72b1e"
    else
      url "https://github.com/casonadams/ripwire-rs/releases/download/v0.7.3/ripwire-rs-0.7.3-x86_64-apple-darwin.tar.gz"
      sha256 "bde80cbe6fa5b03c91a2b3b62efc13c8c23a6f05362dc17e4edf53f321b202bd"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/casonadams/ripwire-rs/releases/download/v0.7.3/ripwire-rs-0.7.3-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e24b6ef05e2256d35e3618dc67924b8f7e8160feb6ca0f63affe4aa590d33381"
    else
      url "https://github.com/casonadams/ripwire-rs/releases/download/v0.7.3/ripwire-rs-0.7.3-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f7a805943c88712692e846ad596c55b608fbc00029ea3cb1105fdb7f361d73fc"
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

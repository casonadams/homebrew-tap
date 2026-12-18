class RipwireRs < Formula
  desc "High-throughput agent context router and deterministic static analysis engine"
  homepage "https://github.com/casonadams/ripwire-rs"
  version "0.7.6"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/casonadams/ripwire-rs/releases/download/v0.7.6/ripwire-rs-0.7.6-aarch64-apple-darwin.tar.gz"
      sha256 "76140758ddcdc2c94a87d1879f8eb3654b635093f94e944c90360cdda0091f62"
    else
      url "https://github.com/casonadams/ripwire-rs/releases/download/v0.7.6/ripwire-rs-0.7.6-x86_64-apple-darwin.tar.gz"
      sha256 "c962196cad3b71e4f0108d8dd88aa6df5ec06cb97152e92319227271e2cee6ce"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/casonadams/ripwire-rs/releases/download/v0.7.6/ripwire-rs-0.7.6-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "cc7157f282983634aad666c88a49daf72ff079110729f87daaaacdcf5908170a"
    else
      url "https://github.com/casonadams/ripwire-rs/releases/download/v0.7.6/ripwire-rs-0.7.6-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "153697b7bf440e8abb5170f953fc82f75f2a7d45d308cc975be53f8c1215ae73"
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

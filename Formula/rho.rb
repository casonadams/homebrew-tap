class Rho < Formula
  desc "Minimal agentic coding CLI harness in Rust"
  homepage "https://github.com/casonadams/rho"
  version "0.18.1"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/casonadams/rho/releases/download/v0.18.1/rho-0.18.1-aarch64-apple-darwin.tar.gz"
      sha256 "12d4e86f0515db0d164272830f12cc22b8c136c3338c9e0f69367b067187e32c"
    else
      url "https://github.com/casonadams/rho/releases/download/v0.18.1/rho-0.18.1-x86_64-apple-darwin.tar.gz"
      sha256 "7bc88ed6dd24a8d4ae00f722f987e4c974463b9bd293a1a5eb0dd3c84a591972"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/casonadams/rho/releases/download/v0.18.1/rho-0.18.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "098cbe9f0db9f4b015bed2ad21e379bafdbdd76d49e43fa6ff75535fc801a620"
    else
      url "https://github.com/casonadams/rho/releases/download/v0.18.1/rho-0.18.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ac7b0e065c1055bdb0e1920ca641c1dd406936455c4eb53838e3042ebc2b3075"
    end
  end

  def install
    bin.install "rho"
  end

  test do
    assert_match "rho #{version}", shell_output("#{bin}/rho --version")
  end
end

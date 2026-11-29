class Rho < Formula
  desc "Minimal agentic coding CLI harness in Rust"
  homepage "https://github.com/casonadams/rho"
  version "0.18.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/casonadams/rho/releases/download/v0.18.0/rho-0.18.0-aarch64-apple-darwin.tar.gz"
      sha256 "13d157330049227e1c3a887b80695faa1346cdda6fe0294ffeb83080a57f2246"
    else
      url "https://github.com/casonadams/rho/releases/download/v0.18.0/rho-0.18.0-x86_64-apple-darwin.tar.gz"
      sha256 "71b7c2aab1cc18908a936a400d5391406a9fdaaa555cb2aed5f48bbc52deaa8f"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/casonadams/rho/releases/download/v0.18.0/rho-0.18.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f69afa16f15caab094f38cb10cada8b610aebe18ed3af82c89cee1ee1b2e0369"
    else
      url "https://github.com/casonadams/rho/releases/download/v0.18.0/rho-0.18.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d7b3d6c76021ac09c79f294b490352aa0aacb5c805d29f4adfb681084a514588"
    end
  end

  def install
    bin.install "rho"
  end

  test do
    assert_match "rho #{version}", shell_output("#{bin}/rho --version")
  end
end

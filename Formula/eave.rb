require "shellwords"

class Eave < Formula
  desc "Git-backed dotfile manager compatible with yadm repositories"
  homepage "https://github.com/casonadams/eave"
  url "https://github.com/casonadams/eave/archive/refs/tags/v0.1.1.tar.gz"
  sha256 "d56cd1afdfa652c4ce4028e38048dd3544dd969defe05ad326c6183b7b786749"
  license "MIT"

  depends_on "rust" => :build
  depends_on "git"

  def install
    system "cargo", "install", *std_cargo_args
    man1.install "man/man1/eave.1"
    pkgshare.install "eave.plugin.zsh"
    (zsh_completion/"_eave").write <<~EOS
      #compdef eave
      source #{(pkgshare/"eave.plugin.zsh").to_s.shellescape}
      _eave "$@"
    EOS
  end

  test do
    ENV["HOME"] = testpath
    system bin/"eave", "init", "-b", "main"
    (testpath/".example").write "example\n"
    system bin/"eave", "add", ".example"
    assert_equal ".example\n", shell_output("#{bin}/eave list -a")
  end
end

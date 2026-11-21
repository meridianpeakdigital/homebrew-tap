class MeridianLint < Formula
  desc "Zero-egress infrastructure security, AST & compliance CLI scanner"
  homepage "https://meridianpeakdigital.com/tools"
  url "https://github.com/meridianpeakdigital/homebrew-tap/releases/download/v2.4.0/meridian-lint-2.4.0.tar.gz"
  sha256 "b8c223505e6d7b3d6c55400830d2fd5a59868003acd0ffd99182e28d8a13fe01"
  license "MIT"
  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"meridian-lint/meridian-lint"
  end
  test do
    assert_match "2.4.0", shell_output("#{bin}/meridian-lint --version")
  end
end

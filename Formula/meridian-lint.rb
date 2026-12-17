class MeridianLint < Formula
  desc "Zero-egress infrastructure security, AST & compliance CLI scanner & MCP server"
  homepage "https://meridianpeakdigital.com/tools/meridian-lint"
  url "https://github.com/meridianpeakdigital/homebrew-tap/releases/download/v2.8.2/meridian-lint-2.8.2.tar.gz"
  sha256 "84d456a6aaae3fcb3a3514595d68854ab531ecda44f4ac43621807d0a237904e"
  license "MIT"
  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"meridian-lint/meridian-lint"
  end
  test do
    assert_match "2.8.2", shell_output("#{bin}/meridian-lint --version")
  end
end

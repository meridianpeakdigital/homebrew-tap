class MeridianLint < Formula
  desc "Zero-egress infrastructure security, AST & compliance CLI scanner & MCP server"
  homepage "https://meridianpeakdigital.com/tools/meridian-lint"
  url "https://github.com/meridianpeakdigital/homebrew-tap/releases/download/v2.9.1/meridian-lint-2.9.1.tar.gz"
  sha256 "27dd4cf73d97a8c24b11e5cc0a340396af7a2c851f11ddc45fcf044bd7903022"
  license "MIT"
  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"meridian-lint/meridian-lint"
  end
  test do
    assert_match "2.9.1", shell_output("#{bin}/meridian-lint --version")
  end
end

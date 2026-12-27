class MeridianLint < Formula
  desc "Zero-egress infrastructure security, AST & compliance CLI scanner & MCP server"
  homepage "https://meridianpeakdigital.com/tools/meridian-lint"
  url "https://github.com/meridianpeakdigital/homebrew-tap/releases/download/v2.9.0/meridian-lint-2.9.0.tar.gz"
  sha256 "509f66fdcaaaaac59717fd9abeb6787cd3becf43852541040a7c907c352f0d95"
  license "MIT"
  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"meridian-lint/meridian-lint"
  end
  test do
    assert_match "2.9.0", shell_output("#{bin}/meridian-lint --version")
  end
end

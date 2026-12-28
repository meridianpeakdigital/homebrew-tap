class MeridianLint < Formula
  desc "Local infrastructure security & compliance CLI with zero-egress stdio MCP server"
  homepage "https://meridianpeakdigital.com/tools/meridian-lint"
  url "https://github.com/meridianpeakdigital/homebrew-tap/releases/download/v2.9.2/meridian-lint-2.9.2.tar.gz"
  sha256 "9f26092de369d86625426257c4e8fa09339e4cec79269ccbe2c598750d457f61"
  license "MIT"
  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"meridian-lint/meridian-lint"
  end
  test do
    assert_match "2.9.2", shell_output("#{bin}/meridian-lint --version")
  end
end

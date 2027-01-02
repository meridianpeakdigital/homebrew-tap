class MeridianLint < Formula
  desc "Local infrastructure security & compliance CLI with zero-egress stdio MCP server"
  homepage "https://meridianpeakdigital.com/tools/meridian-lint"
  url "https://github.com/meridianpeakdigital/homebrew-tap/releases/download/v2.9.8/meridian-lint-2.9.8.tar.gz"
  sha256 "cd4f51e73b62084d1645875d37a27fc14b5ea20411eef8b29fcc90911f2f0a9a"
  license "MIT"
  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"meridian-lint/meridian-lint"
  end
  test do
    assert_match "2.9.8", shell_output("#{bin}/meridian-lint --version")
  end
end

class MeridianLint < Formula
  desc "Local infrastructure security & compliance CLI with zero-egress stdio MCP server"
  homepage "https://meridianpeakdigital.com/tools/meridian-lint"
  url "https://github.com/meridianpeakdigital/homebrew-tap/releases/download/v2.9.5/meridian-lint-2.9.5.tar.gz"
  sha256 "8638db354201a34dcff89a6eb390ca3fbe9d17c070bc4dd2cb8cbaab3f9697da"
  license "MIT"
  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"meridian-lint/meridian-lint"
  end
  test do
    assert_match "2.9.5", shell_output("#{bin}/meridian-lint --version")
  end
end

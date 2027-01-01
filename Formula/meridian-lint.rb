class MeridianLint < Formula
  desc "Local infrastructure security & compliance CLI with zero-egress stdio MCP server"
  homepage "https://meridianpeakdigital.com/tools/meridian-lint"
  url "https://github.com/meridianpeakdigital/homebrew-tap/releases/download/v2.9.3/meridian-lint-2.9.3.tar.gz"
  sha256 "97295b2ecbd2ec4149c44035685bf251e76e0b820d47d01d00c982a78f08c549"
  license "MIT"
  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"meridian-lint/meridian-lint"
  end
  test do
    assert_match "2.9.3", shell_output("#{bin}/meridian-lint --version")
  end
end

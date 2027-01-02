class MeridianLint < Formula
  desc "Local infrastructure security & compliance CLI with zero-egress stdio MCP server"
  homepage "https://meridianpeakdigital.com/tools/meridian-lint"
  url "https://github.com/meridianpeakdigital/homebrew-tap/releases/download/v2.9.7/meridian-lint-2.9.7.tar.gz"
  sha256 "5bbb04e8e770152a6edfc8e01c947b4ff722ec85c2517211bc8aac7b18a9d3ca"
  license "MIT"
  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"meridian-lint/meridian-lint"
  end
  test do
    assert_match "2.9.7", shell_output("#{bin}/meridian-lint --version")
  end
end

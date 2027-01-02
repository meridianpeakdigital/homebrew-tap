class MeridianLint < Formula
  desc "Local infrastructure security & compliance CLI with zero-egress stdio MCP server"
  homepage "https://meridianpeakdigital.com/tools/meridian-lint"
  url "https://github.com/meridianpeakdigital/homebrew-tap/releases/download/v2.9.4/meridian-lint-2.9.4.tar.gz"
  sha256 "34b901daa1cb61e5a5ee4ad1051717e60215c8d860cf6f406c552f30265f2235"
  license "MIT"
  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"meridian-lint/meridian-lint"
  end
  test do
    assert_match "2.9.4", shell_output("#{bin}/meridian-lint --version")
  end
end

class MeridianLint < Formula
  desc "Local infrastructure security & compliance CLI with zero-egress stdio MCP server"
  homepage "https://meridianpeakdigital.com/tools/meridian-lint"
  url "https://github.com/meridianpeakdigital/homebrew-tap/releases/download/v2.9.6/meridian-lint-2.9.6.tar.gz"
  sha256 "f99561f5a9408ef93e8dfaf4031884c7a58fe101b407f5a5aabf119d029742e7"
  license "MIT"
  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"meridian-lint/meridian-lint"
  end
  test do
    assert_match "2.9.6", shell_output("#{bin}/meridian-lint --version")
  end
end

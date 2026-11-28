class ClaudeRcSupervisor < Formula
  desc "Keep every `claude rc` (Remote Control) server alive on a Mac (unofficial)"
  homepage "https://github.com/mralexivy/claude-rc-supervisor"
  url "https://github.com/mralexivy/claude-rc-supervisor/archive/refs/tags/v0.2.0.tar.gz"
  sha256 "24efd964a89841e3576d7a459b6b064518a400b76b7f5489d78b26fd1213c1d4"
  license "MIT"

  depends_on :macos

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"claude-rc-supervisor"
    bin.install_symlink libexec/"claude-rc-keepalive"
  end

  def caveats
    <<~EOS
      Start it with:  claude-rc-supervisor install
      then open a new terminal. Not affiliated with or endorsed by Anthropic.
    EOS
  end

  test do
    assert_match "usage", shell_output("#{bin}/claude-rc-supervisor 2>&1", 2)
    assert_match version.to_s, shell_output("#{bin}/claude-rc-keepalive version")
  end
end

class CcResume < Formula
  desc "TUI to browse, resume, export and clean up Claude Code sessions"
  homepage "https://github.com/0cool-f/cc-resume"
  url "https://github.com/0cool-f/cc-resume/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "3bb5c21cc7320106b13175fa60d6cd6ec2aa815feab1a9c9e93c9c845dfe6a45"
  license "AGPL-3.0-only"

  depends_on "go" => :build

  def install
    ENV["CGO_ENABLED"] = "0"
    system "go", "build", *std_go_args(ldflags: "-X main.version=v#{version}")
  end

  test do
    assert_match "cc-resume v#{version}", shell_output("#{bin}/cc-resume --version")
  end
end

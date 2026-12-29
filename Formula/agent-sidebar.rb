class AgentSidebar < Formula
  desc "Claude Code mod showing every subagent and teammate in a side pane"
  homepage "https://github.com/shaasa/agent-sidebar"
  url "https://github.com/shaasa/agent-sidebar/archive/refs/tags/v2.1.0.tar.gz"
  sha256 "283acc8e47aafae869c42f46f27a166bed2076b2dff582319f5811ac28b2c4dc"
  # MIT with the Commons Clause condition, which has no SPDX identifier
  license :cannot_represent

  def install
    pkgshare.install ".claude-plugin", "hooks", "types"
  end

  def caveats
    <<~EOS
      This is a Claude Code plugin. Load it with:
        claude --plugin-dir #{opt_pkgshare}
    EOS
  end

  test do
    manifest = JSON.parse((pkgshare/".claude-plugin/plugin.json").read)
    assert_equal "agent-sidebar", manifest["name"]
    assert_path_exists pkgshare/"hooks/register.tsx"
  end
end

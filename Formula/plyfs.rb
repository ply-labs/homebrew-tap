# typed: false
# frozen_string_literal: true

class Plyfs < Formula
  desc "Cross-platform VFS mounter and CowGit CoW Git sandboxes"
  homepage "https://ply-labs.github.io/"
  url "https://github.com/ply-labs/plyfs/releases/download/v0.7.3/plyfs-macos-mit-0.7.3-universal.tar.gz"
  version "0.7.3"
  sha256 "27e3d305ecc4b5d51594fcdeecb00ff31bf10544f8cca7fff77969c4a8921ecd"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_linux do
    on_intel do
      url "https://github.com/ply-labs/plyfs/releases/download/v0.7.3/plyfs-linux-mit-0.7.3-x86_64-static.tar.gz"
      sha256 "5153214f0c896ac8e1af132e53a2c8d33aac140fc3b5c9a39f25826b5f392083"
    end

    on_arm do
      url "https://github.com/ply-labs/plyfs/releases/download/v0.7.3/plyfs-linux-mit-0.7.3-aarch64-static.tar.gz"
      sha256 "299cff0f43151deb47d260579910571ff54de8425d5cf43cf87c0339fae25a3f"
    end
  end

  def install
    prefix.install Dir["*"]
  end

  def caveats
    <<~EOS
      Installed tools:
        - plyfs / plyfs-inspect : zero-extract image inspection (28+ formats; Linux also includes FUSE3 mounter)
        - cowgit / git-cow      : instant Copy-on-Write Git sandboxes, worktrees & 30-tool MCP server

      Verify environment readiness:
        plyfs doctor
        cowgit doctor
    EOS
  end

  test do
    assert_match "plyfs 0.7.3", shell_output("#{bin}/plyfs --version")
    assert_match "cowgit", shell_output("#{bin}/cowgit --version")
    assert_match "cowgit", shell_output("#{bin}/git-cow --version")

    mcp_out = pipe_output("#{bin}/cowgit mcp", "{\"jsonrpc\":\"2.0\",\"id\":1,\"method\":\"tools/list\"}\n")
    assert_match "sandbox_create", mcp_out
    assert_match "worktree_remove", mcp_out
  end
end

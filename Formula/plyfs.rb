# typed: false
# frozen_string_literal: true

class Plyfs < Formula
  desc "Cross-platform VFS mounter and CowGit CoW Git sandboxes"
  homepage "https://plyfs.github.io/"
  url "https://github.com/plyfs/plyfs/releases/download/v0.6.0/plyfs-macos-mit-0.6.0-universal.tar.gz"
  version "0.6.0"
  sha256 "e531638b95db79ffae46c02bc5f7ce9e4bf26907e84566d91d16ac092a67a9eb"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_linux do
    on_intel do
      url "https://github.com/plyfs/plyfs/releases/download/v0.6.0/plyfs-linux-mit-0.6.0-x86_64-static.tar.gz"
      sha256 "56c8e256100ce7e1f5ca4f9854224540f3db12e4c81ec2291b696ee833ed139f"
    end

    on_arm do
      url "https://github.com/plyfs/plyfs/releases/download/v0.6.0/plyfs-linux-mit-0.6.0-aarch64-static.tar.gz"
      sha256 "c47754e2870434dcec3ed6096572b239dc9b18d4a21a1cbe407f3d1540eac59e"
    end
  end

  def install
    prefix.install Dir["*"]
  end

  def caveats
    <<~EOS
      Installed tools:
        - plyfs / plyfs-inspect : zero-extract image inspection (28+ formats; Linux also includes FUSE3 mounter)
        - cowgit / git-cow      : instant Copy-on-Write Git sandboxes, worktrees & 21+ tool MCP server

      Verify environment readiness:
        plyfs doctor
        cowgit doctor
    EOS
  end

  test do
    assert_match "plyfs 0.6.0", shell_output("#{bin}/plyfs --version")
    assert_match "cowgit", shell_output("#{bin}/cowgit --version")
    assert_match "cowgit", shell_output("#{bin}/git-cow --version")

    mcp_out = pipe_output("#{bin}/cowgit mcp", "{\"jsonrpc\":\"2.0\",\"id\":1,\"method\":\"tools/list\"}\n")
    assert_match "sandbox_create", mcp_out
    assert_match "worktree_remove", mcp_out
  end
end

# typed: false
# frozen_string_literal: true

class Plyfs < Formula
  desc "Cross-platform VFS mounter and CowGit CoW Git sandboxes"
  homepage "https://ply-labs.github.io/"
  url "https://github.com/ply-labs/plyfs/releases/download/v0.7.6/plyfs-macos-mit-0.7.6-universal.tar.gz"
  version "0.7.6"
  sha256 "aa94219f21f6c68e30c6c03d89da06e16b0f64b6216cc7e46b653dab199eb171"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_linux do
    on_intel do
      url "https://github.com/ply-labs/plyfs/releases/download/v0.7.6/plyfs-linux-mit-0.7.6-x86_64-static.tar.gz"
      sha256 "d58f7733a73b0ee3fba0880d7f768b43d152514fb6a7dfab6b8ee742187799cf"
    end

    on_arm do
      url "https://github.com/ply-labs/plyfs/releases/download/v0.7.6/plyfs-linux-mit-0.7.6-aarch64-static.tar.gz"
      sha256 "0de72fd354713ca2654490c58e21e424b88d090a41b424ca7f8f32a4f9b99e09"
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
    assert_match "plyfs 0.7.6", shell_output("#{bin}/plyfs --version")
    assert_match "cowgit", shell_output("#{bin}/cowgit --version")
    assert_match "cowgit", shell_output("#{bin}/git-cow --version")

    mcp_out = pipe_output("#{bin}/cowgit mcp", "{\"jsonrpc\":\"2.0\",\"id\":1,\"method\":\"tools/list\"}\n")
    assert_match "sandbox_create", mcp_out
    assert_match "worktree_remove", mcp_out
  end
end

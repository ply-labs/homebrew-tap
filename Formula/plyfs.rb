# typed: false
# frozen_string_literal: true

class Plyfs < Formula
  desc "Cross-platform VFS mounter and CowGit CoW Git sandboxes"
  homepage "https://plyfs.github.io/"
  url "https://github.com/plyfs/plyfs/releases/download/v0.5.8/plyfs-macos-mit-0.5.8-universal.tar.gz"
  version "0.5.8"
  sha256 "ab56be6fee82e5aa1bb46baaffe48509cc882f86267c7a192e7827dc80508f64"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_linux do
    on_intel do
      url "https://github.com/plyfs/plyfs/releases/download/v0.5.8/plyfs-linux-mit-0.5.8-x86_64-static.tar.gz"
      sha256 "3655f5170f0848056a4f85ef9acd4fabb742201a864d11eea7371a7f64a16126"
    end

    on_arm do
      url "https://github.com/plyfs/plyfs/releases/download/v0.5.8/plyfs-linux-mit-0.5.8-aarch64-static.tar.gz"
      sha256 "055d73c039846d04f658630716c291c5316f2357ce1befb0ec088dd6c9ac4a63"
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
    assert_match "plyfs 0.5.8", shell_output("#{bin}/plyfs --version")
    assert_match "cowgit", shell_output("#{bin}/cowgit --version")
    assert_match "cowgit", shell_output("#{bin}/git-cow --version")

    mcp_out = pipe_output("#{bin}/cowgit mcp", "{\"jsonrpc\":\"2.0\",\"id\":1,\"method\":\"tools/list\"}\n")
    assert_match "sandbox_create", mcp_out
    assert_match "worktree_remove", mcp_out
  end
end

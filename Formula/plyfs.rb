# typed: false
# frozen_string_literal: true

class Plyfs < Formula
  desc "Cross-platform VFS mounter and CowGit CoW Git sandboxes"
  homepage "https://plyfs.github.io/"
  url "https://github.com/plyfs/plyfs/releases/download/v0.7.0/plyfs-macos-mit-0.7.0-universal.tar.gz"
  version "0.7.0"
  sha256 "e9a805509e05f3a90b37a9ae1ecb5f7b2b5c0f49c003e175cb6334ce032e867c"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_linux do
    on_intel do
      url "https://github.com/plyfs/plyfs/releases/download/v0.7.0/plyfs-linux-mit-0.7.0-x86_64-static.tar.gz"
      sha256 "26c8a1d1d5f597290082571dbc0fdfedf7f2d779aceb713d2bc97e65e15ab78e"
    end

    on_arm do
      url "https://github.com/plyfs/plyfs/releases/download/v0.7.0/plyfs-linux-mit-0.7.0-aarch64-static.tar.gz"
      sha256 "495acd7f87fa0b08dfcbb50d03af21d02831c474bbf19249d8b537290cfdaaf2"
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
    assert_match "plyfs 0.7.0", shell_output("#{bin}/plyfs --version")
    assert_match "cowgit", shell_output("#{bin}/cowgit --version")
    assert_match "cowgit", shell_output("#{bin}/git-cow --version")

    mcp_out = pipe_output("#{bin}/cowgit mcp", "{\"jsonrpc\":\"2.0\",\"id\":1,\"method\":\"tools/list\"}\n")
    assert_match "sandbox_create", mcp_out
    assert_match "worktree_remove", mcp_out
  end
end

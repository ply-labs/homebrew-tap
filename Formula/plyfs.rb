# typed: false
# frozen_string_literal: true

class Plyfs < Formula
  desc "Cross-platform VFS mounter and CowGit CoW Git sandboxes"
  homepage "https://ply-labs.github.io/"
  url "https://github.com/ply-labs/plyfs/releases/download/v0.7.2/plyfs-macos-mit-0.7.2-universal.tar.gz"
  version "0.7.2"
  sha256 "48749a18ec43a52735609a4b82fc291cba83b1e1e499086aa5e9cca085be7408"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_linux do
    on_intel do
      url "https://github.com/ply-labs/plyfs/releases/download/v0.7.2/plyfs-linux-mit-0.7.2-x86_64-static.tar.gz"
      sha256 "76257be290cf57a85d0925800df96bdc450cf5501f78b44c7979e724d470b613"
    end

    on_arm do
      url "https://github.com/ply-labs/plyfs/releases/download/v0.7.2/plyfs-linux-mit-0.7.2-aarch64-static.tar.gz"
      sha256 "e3ece14b1678aca32503d47b0c0dd6e203d6475b113eb66af4a92fd8e237a720"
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
    assert_match "plyfs 0.7.2", shell_output("#{bin}/plyfs --version")
    assert_match "cowgit", shell_output("#{bin}/cowgit --version")
    assert_match "cowgit", shell_output("#{bin}/git-cow --version")

    mcp_out = pipe_output("#{bin}/cowgit mcp", "{\"jsonrpc\":\"2.0\",\"id\":1,\"method\":\"tools/list\"}\n")
    assert_match "sandbox_create", mcp_out
    assert_match "worktree_remove", mcp_out
  end
end

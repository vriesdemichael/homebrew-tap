class MmMcp < Formula
  desc "An MCP server for Mattermost"
  homepage "https://github.com/vriesdemichael/mm-mcp"
  version "0.4.3"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/vriesdemichael/mm-mcp/releases/download/v0.4.3/mm-mcp_0.4.3_darwin_arm64.tar.gz"
      sha256 "82a377ee450674fce56cbc44d936b20465c50166e0c9ada87b01fa5cfc2ab468"
    end
    on_intel do
      url "https://github.com/vriesdemichael/mm-mcp/releases/download/v0.4.3/mm-mcp_0.4.3_darwin_amd64.tar.gz"
      sha256 "bb65a75a897d162d7cf45d8b4d8e62b3c69fb7137b095b53225914ba58ebabed"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/vriesdemichael/mm-mcp/releases/download/v0.4.3/mm-mcp_0.4.3_linux_arm64.tar.gz"
      sha256 "5edec24b62313a5be812778b5d3861bbe54e60d19fd7764c4922f857a79e7085"
    end
    on_intel do
      url "https://github.com/vriesdemichael/mm-mcp/releases/download/v0.4.3/mm-mcp_0.4.3_linux_amd64.tar.gz"
      sha256 "98d84c879921d5ced97b8a3bface4a021eb900894ff9bceac01e550b6d04474c"
    end
  end

  def install
    bin.install "mm-mcp"
  end

  test do
    assert_match "mm-mcp v#{version}", shell_output("#{bin}/mm-mcp version")
  end
end

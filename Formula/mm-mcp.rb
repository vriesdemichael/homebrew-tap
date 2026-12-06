class MmMcp < Formula
  desc "An MCP server for Mattermost"
  homepage "https://github.com/vriesdemichael/mm-mcp"
  version "0.4.2"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/vriesdemichael/mm-mcp/releases/download/v0.4.2/mm-mcp_0.4.2_darwin_arm64.tar.gz"
      sha256 "6bbe847f574ade2d05f1d92b3688c3c44595fa26959fa89b1eeedf06493185a4"
    end
    on_intel do
      url "https://github.com/vriesdemichael/mm-mcp/releases/download/v0.4.2/mm-mcp_0.4.2_darwin_amd64.tar.gz"
      sha256 "91928b5197d73e14a75b1ddb08c08a8851cf20d5f4eb04d6798f80fc7c6f405d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/vriesdemichael/mm-mcp/releases/download/v0.4.2/mm-mcp_0.4.2_linux_arm64.tar.gz"
      sha256 "da9363d075a40e6f35fcb7aa78b7c5bf0ec352f3ce021e526638dfb48a6697e8"
    end
    on_intel do
      url "https://github.com/vriesdemichael/mm-mcp/releases/download/v0.4.2/mm-mcp_0.4.2_linux_amd64.tar.gz"
      sha256 "aef5a94fbd2143b16475cd6e154427591e473d89252fa05ec537b6cc3cb4d299"
    end
  end

  def install
    bin.install "mm-mcp"
  end

  test do
    assert_match "mm-mcp v#{version}", shell_output("#{bin}/mm-mcp version")
  end
end

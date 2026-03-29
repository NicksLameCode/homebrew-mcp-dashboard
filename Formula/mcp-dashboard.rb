class McpDashboard < Formula
  desc "TUI dashboard for monitoring MCP (Model Context Protocol) servers"
  homepage "https://github.com/nickslamecode/mcp-dashboard"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/nickslamecode/mcp-dashboard/releases/download/v#{version}/mcp-dashboard-x86_64-macos.tar.gz"
      sha256 "PLACEHOLDER_SHA256_X86_64_MACOS"
    end

    on_arm do
      url "https://github.com/nickslamecode/mcp-dashboard/releases/download/v#{version}/mcp-dashboard-aarch64-macos.tar.gz"
      sha256 "PLACEHOLDER_SHA256_AARCH64_MACOS"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/nickslamecode/mcp-dashboard/releases/download/v#{version}/mcp-dashboard-x86_64-linux.tar.gz"
      sha256 "PLACEHOLDER_SHA256_X86_64_LINUX"
    end

    on_arm do
      url "https://github.com/nickslamecode/mcp-dashboard/releases/download/v#{version}/mcp-dashboard-aarch64-linux.tar.gz"
      sha256 "PLACEHOLDER_SHA256_AARCH64_LINUX"
    end
  end

  def install
    bin.install "mcp-dashboard"
  end

  test do
    assert_match "mcp-dashboard", shell_output("#{bin}/mcp-dashboard --help 2>&1", 1)
  end
end

class McpDashboard < Formula
  desc "TUI dashboard for managing and monitoring MCP (Model Context Protocol) servers"
  homepage "https://github.com/nickslamecode/mcp-dashboard"
  version "0.2.0"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/nickslamecode/mcp-dashboard/releases/download/v#{version}/mcp-dashboard-x86_64-macos.tar.gz"
      sha256 "0654890393acbee00520fbed598bac264383611ff970b26f711246a5bc187a3b"
    end

    on_arm do
      url "https://github.com/nickslamecode/mcp-dashboard/releases/download/v#{version}/mcp-dashboard-aarch64-macos.tar.gz"
      sha256 "aa476d21ea5dffab7a5c4b3f204523c995b3193aa5f4883cf3599e0a19297fd2"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/nickslamecode/mcp-dashboard/releases/download/v#{version}/mcp-dashboard-x86_64-linux.tar.gz"
      sha256 "5716f9df0d5a387dc1e56ff962256858059e8b06b748528f3bf4b2266a45b4cb"
    end

    on_arm do
      url "https://github.com/nickslamecode/mcp-dashboard/releases/download/v#{version}/mcp-dashboard-aarch64-linux.tar.gz"
      sha256 "548508f2990646ac355983da62d70bc7fea76a41e9bf7076e13a403e31a9e266"
    end
  end

  def install
    bin.install "mcp-dashboard"
  end

  test do
    assert_match "mcp-dashboard", shell_output("#{bin}/mcp-dashboard --help 2>&1", 1)
  end
end

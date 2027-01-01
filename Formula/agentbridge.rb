class Agentbridge < Formula
  desc "Local mailbox for AI sessions on one machine"
  homepage "https://github.com/foobar-beer/agent-bridge"
  # Homebrew would take the 64 of amd64 and arm64 for the version.
  version "0.4.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/foobar-beer/agent-bridge/releases/download/v0.4.3/agent-bridge-v0.4.3-darwin-arm64.tar.gz"
      sha256 "0edda800a2ee4e457fc57a40bd967d51fd4aecd12eca571d3b94d31e0b375e9d"
    end
    on_intel do
      url "https://github.com/foobar-beer/agent-bridge/releases/download/v0.4.3/agent-bridge-v0.4.3-darwin-amd64.tar.gz"
      sha256 "379f399313d4e6d6a65e9ce6a168851f91ab0b04402c6de5551e564d60336529"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/foobar-beer/agent-bridge/releases/download/v0.4.3/agent-bridge-v0.4.3-linux-arm64.tar.gz"
      sha256 "2b1a920d98b1a51176d5e0d096b31efab0af1bc30d9b21491f613437d741b2e6"
    end
    on_intel do
      url "https://github.com/foobar-beer/agent-bridge/releases/download/v0.4.3/agent-bridge-v0.4.3-linux-amd64.tar.gz"
      sha256 "a6dbea27a660e0a7d04f8171f0281caa4fdb9472f0f19aff054ba67f9e645ebf"
    end
  end

  def install
    bin.install "agent-bridge"
  end

  test do
    assert_equal "agent-bridge v#{version}", shell_output("#{bin}/agent-bridge version").strip
  end
end

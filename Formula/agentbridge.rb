class Agentbridge < Formula
  desc "Local mailbox for AI sessions on one machine"
  homepage "https://github.com/foobar-beer/agent-bridge"
  # Homebrew would take the 64 of amd64 and arm64 for the version.
  version "0.4.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/foobar-beer/agent-bridge/releases/download/v0.4.2/agent-bridge-v0.4.2-darwin-arm64.tar.gz"
      sha256 "aba04c0f12fc2944a612f61ee49f37c633966894e289ed19c46760008f821674"
    end
    on_intel do
      url "https://github.com/foobar-beer/agent-bridge/releases/download/v0.4.2/agent-bridge-v0.4.2-darwin-amd64.tar.gz"
      sha256 "7e90fda0b9dd785d7dbb9de6d5e2fb812a1606e7e20e745193b5a14aaedc122d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/foobar-beer/agent-bridge/releases/download/v0.4.2/agent-bridge-v0.4.2-linux-arm64.tar.gz"
      sha256 "70853bebeb7379f8364fed038475c1da3332df019f83f2194ba4cc3cb6f59789"
    end
    on_intel do
      url "https://github.com/foobar-beer/agent-bridge/releases/download/v0.4.2/agent-bridge-v0.4.2-linux-amd64.tar.gz"
      sha256 "3efad209b6ef4621e48377e591f62a70afea4a4469eaa963d3acaa7acca13c0b"
    end
  end

  def install
    bin.install "agent-bridge"
  end

  test do
    assert_equal "agent-bridge v#{version}", shell_output("#{bin}/agent-bridge version").strip
  end
end

class Agentbridge < Formula
  desc "Local mailbox for AI sessions on one machine"
  homepage "https://github.com/foobar-beer/agent-bridge"
  # Homebrew would take the 64 of amd64 and arm64 for the version.
  version "0.5.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/foobar-beer/agent-bridge/releases/download/v0.5.1/agent-bridge-v0.5.1-darwin-arm64.tar.gz"
      sha256 "d44d45346feb5f2abbdde0335f47430ddb4fa35d2838979f47f91f3a31bbe82c"
    end
    on_intel do
      url "https://github.com/foobar-beer/agent-bridge/releases/download/v0.5.1/agent-bridge-v0.5.1-darwin-amd64.tar.gz"
      sha256 "9b24ca7e05803117f7315f581b80cfe5eb22745c31aec1ec56b7f7f2a329d5fc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/foobar-beer/agent-bridge/releases/download/v0.5.1/agent-bridge-v0.5.1-linux-arm64.tar.gz"
      sha256 "e51cd873c08c1f0fe1777a34081b0087a129f9c29f86095830f0e86d3bb57d23"
    end
    on_intel do
      url "https://github.com/foobar-beer/agent-bridge/releases/download/v0.5.1/agent-bridge-v0.5.1-linux-amd64.tar.gz"
      sha256 "d42a6f6bdf57b7cad1e639d60418955c6c6944f0cbb5913fd2cf52c4f4cdfabd"
    end
  end

  def install
    bin.install "agent-bridge"
  end

  test do
    assert_equal "agent-bridge v#{version}", shell_output("#{bin}/agent-bridge version").strip
  end
end

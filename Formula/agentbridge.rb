class Agentbridge < Formula
  desc "Local mailbox for AI sessions on one machine"
  homepage "https://github.com/foobar-beer/agent-bridge"
  # Homebrew would take the 64 of amd64 and arm64 for the version.
  version "0.5.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/foobar-beer/agent-bridge/releases/download/v0.5.0/agent-bridge-v0.5.0-darwin-arm64.tar.gz"
      sha256 "84654e4c1ed099a5687afaacdc383c97198fe7ba8db346141928ec168fab5db0"
    end
    on_intel do
      url "https://github.com/foobar-beer/agent-bridge/releases/download/v0.5.0/agent-bridge-v0.5.0-darwin-amd64.tar.gz"
      sha256 "77d679d23f1da5d26c392f423fbbe8664986b8eda373e7e53aed18d66bebbce6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/foobar-beer/agent-bridge/releases/download/v0.5.0/agent-bridge-v0.5.0-linux-arm64.tar.gz"
      sha256 "17f4488487c5311fbe056b293cfebc82c53ecf38fc8e8b930eebabebafd68958"
    end
    on_intel do
      url "https://github.com/foobar-beer/agent-bridge/releases/download/v0.5.0/agent-bridge-v0.5.0-linux-amd64.tar.gz"
      sha256 "30f16e649f707e7002c64abf05e3d529b10e062c168e36d46fec33610dc2db9b"
    end
  end

  def install
    bin.install "agent-bridge"
  end

  test do
    assert_equal "agent-bridge v#{version}", shell_output("#{bin}/agent-bridge version").strip
  end
end

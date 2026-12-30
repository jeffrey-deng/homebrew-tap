class ObscuraStealth < Formula
  desc "Headless browser for AI agents and web scraping"
  homepage "https://github.com/h4ckf0r0day/obscura"
  url "https://github.com/h4ckf0r0day/obscura/releases/download/v0.3.0/obscura-aarch64-macos-stealth.tar.gz"
  sha256 "b1c2d6c0015020f18c755df8d26cd2cf6f1daa58b3d64a1a0913057122c585f5"
  license "Apache-2.0"

  livecheck do
    url :stable
    strategy :github_latest
  end

  def install
    bin.install "obscura", "obscura-worker"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/obscura --version")
  end
end

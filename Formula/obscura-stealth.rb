class ObscuraStealth < Formula
  desc "Headless browser for AI agents and web scraping"
  homepage "https://github.com/h4ckf0r0day/obscura"
  url "https://github.com/h4ckf0r0day/obscura/releases/download/v0.2.9/obscura-aarch64-macos-stealth.tar.gz"
  sha256 "6b45f77a990d68713b5bbc3b36e0e2624cd5b67db8e3f7374b63983e58be0f75"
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

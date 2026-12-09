class ObscuraStealth < Formula
  desc "Headless browser for AI agents and web scraping"
  homepage "https://github.com/h4ckf0r0day/obscura"
  url "https://github.com/h4ckf0r0day/obscura/releases/download/v0.2.8/obscura-aarch64-macos-stealth.tar.gz"
  sha256 "4ca40ef7bf9aac3b24646bc10f4e27df942bf269a2e7918e8ecf3ec9c84ed64b"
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

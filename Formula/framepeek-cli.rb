class FramepeekCli < Formula
  desc "Inspect video and audio files from the command-line or an AI agent"
  homepage "https://www.oscarnord.com/FramePeek/"
  url "https://github.com/oscnord/FramePeek/releases/download/v2.2.1/framepeek-cli-2.2.1.tar.gz"
  sha256 "c95d8475dfba5fe0bbaa83b94ccb976187b946e8c25e13b0a815d7e27df5d7d5"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  depends_on macos: :sequoia

  def install
    bin.install "framepeek-cli"
  end

  test do
    output = shell_output("#{bin}/framepeek-cli #{test_fixtures("test.mp4")} --info --quiet")
    assert_match "H.264", output
  end
end

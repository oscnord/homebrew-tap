class FramepeekCli < Formula
  desc "Inspect video and audio files from the command-line or an AI agent"
  homepage "https://www.oscarnord.com/FramePeek/"
  url "https://github.com/oscnord/FramePeek/releases/download/v2.3.0/framepeek-cli-2.3.0.tar.gz"
  sha256 "5d5782799c1f99d17fe29eda3200b117ed086861f277f8eced2d69f21581dda4"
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

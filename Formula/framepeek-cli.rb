class FramepeekCli < Formula
  desc "Inspect video and audio files from the command-line or an AI agent"
  homepage "https://www.oscarnord.com/FramePeek/"
  url "https://github.com/oscnord/FramePeek/releases/download/v2.2.0/framepeek-cli-2.2.0.tar.gz"
  sha256 "278ebfd54e7182106c85b3a2832afe869ce0787a0c6be6463bd2c36d341c4ed0"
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

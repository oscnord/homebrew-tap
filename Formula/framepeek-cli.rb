class FramepeekCli < Formula
  desc "Inspect video and audio files from the command-line or an AI agent"
  homepage "https://www.oscarnord.com/FramePeek/"
  url "https://github.com/oscnord/FramePeek/releases/download/v2.3.1/framepeek-cli-2.3.1.tar.gz"
  sha256 "91548d152fca9ed6112f5543bf00ed9731e4fa45ea2fdada14df833aa5b88d9f"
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

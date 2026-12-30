cask "framepeek" do
  version "2.2.0"
  sha256 "2ec1e2145c07496fee44844fb8c264acc7b43747c638044dbdabc0b8eca73f80"

  url "https://github.com/oscnord/FramePeek/releases/download/v#{version}/FramePeek-#{version}.dmg"
  name "FramePeek"
  desc "Inspect video and audio files, bitrate, GOP structure and HLS ladders"
  homepage "https://www.oscarnord.com/FramePeek/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :sequoia

  app "FramePeek.app"

  zap trash: [
    "~/Library/Application Scripts/com.oscarnord.framepeek",
    "~/Library/Containers/com.oscarnord.framepeek",
  ]
end

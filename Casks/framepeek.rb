cask "framepeek" do
  version "2.3.1"
  sha256 "7ff13a31b794441358c5be8559a0ffe16f8700f0016534d94645bc37b546b2eb"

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

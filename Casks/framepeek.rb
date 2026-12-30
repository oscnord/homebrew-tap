cask "framepeek" do
  version "2.2.1"
  sha256 "f1539bf5498d73e43605266991277593addc7ca054258a355d1968b11d286057"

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

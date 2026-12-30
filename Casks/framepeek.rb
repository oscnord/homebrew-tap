cask "framepeek" do
  version "2.3.0"
  sha256 "0260220c84f22e73d419279c0fbcbe19c24a032c77da110bf0e48d41ea79de96"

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

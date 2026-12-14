cask "floe" do
  version "0.2.1"
  sha256 "720d322862de786bb2ed1418bc20175a6024660bf006542aeb2d512b1116b36c"

  url "https://floe-updates.thirdpolararch.workers.dev/Floe-#{version}.dmg",
      verified: "floe-updates.thirdpolararch.workers.dev/"
  name "Floe"
  desc "Local file actions and media conversion utility"
  homepage "https://floe.cold.fyi/"

  livecheck do
    url "https://floe-updates.thirdpolararch.workers.dev/download"
    regex(/Floe[._-]v?(\d+(?:\.\d+)+)\.dmg/i)
    strategy :header_match
  end

  auto_updates true
  depends_on arch: :arm64, macos: :sonoma

  app "Floe.app"

  zap trash: [
    "~/Library/Caches/Floe",
    "~/Library/Caches/fyi.cold.floe",
    "~/Library/HTTPStorages/fyi.cold.floe",
    "~/Library/Preferences/fyi.cold.floe.plist",
    "~/Library/Saved Application State/fyi.cold.floe.savedState",
  ]
end

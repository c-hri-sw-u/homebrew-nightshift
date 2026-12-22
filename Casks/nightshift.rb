cask "nightshift" do
  version "0.3.0"
  sha256 "dbd9cbeb87216ad2655409b00ce755d6c5a4c5ec75cd488233d00743621b42b9"

  url "https://github.com/c-hri-sw-u/Nightshift/releases/download/v#{version}/Nightshift-#{version}.dmg"
  name "Nightshift"
  desc "DJ decks in the notch for whatever your Mac is playing"
  homepage "https://github.com/c-hri-sw-u/Nightshift"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: ">= :sonoma"

  app "Nightshift.app"

  zap trash: [
    "~/Library/Caches/com.chriswu.nightshift",
    "~/Library/HTTPStorages/com.chriswu.nightshift",
    "~/Library/Preferences/com.chriswu.nightshift.plist",
    "~/Library/Saved Application State/com.chriswu.nightshift.savedState",
  ]
end

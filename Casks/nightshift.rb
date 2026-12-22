cask "nightshift" do
  version "0.4.1"
  sha256 "894ad3038bc8aae1674ad26ba2913bc8759546e7f7166e1bee53b84e96aff1dc"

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

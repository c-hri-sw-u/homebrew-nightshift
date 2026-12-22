cask "nightshift" do
  version "0.4.0"
  sha256 "e36ce40bbb2282977f9a1b89fb3a2aa0dc4aabcf773eed8beb2cb2c28a582b23"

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

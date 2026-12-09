cask "nightshift" do
  version "0.2.2"
  sha256 "222a8d338746278c8978d526010ed7dfceed28d57d722b1d3e8eb078f7da5733"

  url "https://github.com/c-hri-sw-u/Nightshift/releases/download/v#{version}/Nightshift-#{version}.dmg"
  name "Nightshift"
  desc "DJ decks in the notch for whatever your Mac is playing"
  homepage "https://github.com/c-hri-sw-u/Nightshift"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :sonoma"

  app "Nightshift.app"

  zap trash: [
    "~/Library/Caches/com.chriswu.nightshift",
    "~/Library/HTTPStorages/com.chriswu.nightshift",
    "~/Library/Preferences/com.chriswu.nightshift.plist",
    "~/Library/Saved Application State/com.chriswu.nightshift.savedState",
  ]
end

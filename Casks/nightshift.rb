cask "nightshift" do
  version "0.2.5"
  sha256 "29665cf807d3cbfc7c719f6e6154bd6e85801e1da3edda921a45515efb20e3c1"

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

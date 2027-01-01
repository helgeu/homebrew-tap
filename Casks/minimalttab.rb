cask "minimalttab" do
  version "0.3.0"
  sha256 "ab31dc7d5bd09ce998f24da6c3260cd60dc84f6b6cc9cd43d76660a3c93d47f4"

  url "https://github.com/helgeu/minimalttab/releases/download/v#{version}/MinimAltTab-#{version}.dmg"
  name "MinimAltTab"
  desc "Minimal window switcher on Option+Tab"
  homepage "https://github.com/helgeu/minimalttab"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :sonoma

  app "MinimAltTab.app"

  uninstall quit: "io.github.helgeu.minimalttab"

  zap trash: [
    "~/Library/Preferences/io.github.helgeu.minimalttab.plist",
    "~/Library/Saved Application State/io.github.helgeu.minimalttab.savedState",
  ]
end

cask "minimalttab" do
  version "0.3.1"
  sha256 "cc30bb79b6feab3e7f40a919d9caab03d68c8cc7e13e8af456f35f56728f3c5d"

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

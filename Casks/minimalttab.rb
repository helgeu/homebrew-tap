cask "minimalttab" do
  version "0.2.0"
  sha256 "a0426df3a03f3973d3a327ecc39982191d8a3d7372c15dcaec22a6756ee621be"

  url "https://github.com/helgeu/minimalttab/releases/download/v#{version}/MinimAltTab-#{version}.dmg"
  name "MinimAltTab"
  desc "Minimal window switcher on Option+Tab"
  homepage "https://github.com/helgeu/minimalttab"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "MinimAltTab.app"

  uninstall quit: "io.github.helgeu.minimalttab"

  zap trash: [
    "~/Library/Preferences/io.github.helgeu.minimalttab.plist",
    "~/Library/Saved Application State/io.github.helgeu.minimalttab.savedState",
  ]
end

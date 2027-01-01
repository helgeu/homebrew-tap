cask "minimalttab" do
  version "0.4.0"
  sha256 "f0e715ed3ec9c5c1d4250f9e3221af5389f7a02b151627ee8d0612717381bb83"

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

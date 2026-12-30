cask "minimalttab" do
  version "0.1.0"
  sha256 "e71fa997959d1473450402cb2d95784a4d0720ca019185ab800479984ef4c409"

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

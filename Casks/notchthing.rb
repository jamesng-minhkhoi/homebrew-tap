cask "notchthing" do
  version "2.4.2"
  sha256 "aeec37590449a2f681cc2c45e1990b574de1d366cf5869abb95ffb50808d62ac"

  url "https://github.com/jamesng-minhkhoi/notchthing/releases/download/v#{version}/NotchThing-#{version}-arm64.dmg"
  name "NotchThing"
  desc "Open-source macOS notch workspace & plugin platform"
  homepage "https://notchthing.vercel.app"

  depends_on macos: ">= :sonoma"
  depends_on arch: :arm64

  app "NotchThing.app"

  zap trash: [
    "~/Library/Application Support/NotchThing",
    "~/Library/Preferences/com.notchthing.app.plist",
  ]
end

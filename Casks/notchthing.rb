cask "notchthing" do
  version "2.1.0"
  sha256 "b9ab71973ef542d7c99ec175bcb77a5780a35a8269016cc6412ee48e2e42a7a8"

  url "https://github.com/jamesng-minhkhoi/notchthing/releases/download/v#{version}/NotchThing-#{version}-arm64.dmg"
  name "NotchThing"
  desc "Open-source, customizable plugin platform for your MacBook notch"
  homepage "https://notchthing.vercel.app"

  depends_on macos: ">= :sonoma"
  depends_on arch: :arm64

  app "NotchThing.app"

  zap trash: [
    "~/Library/Application Support/NotchThing",
    "~/Library/Preferences/com.notchthing.app.plist",
  ]
end

cask "notchthing" do
  version "2.4.3"
  sha256 "3ba99ef8e97212c0f63310a5190efaddbb608fb2390b2a07c4014950d8e36542"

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

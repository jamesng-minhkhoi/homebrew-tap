cask "notchthing" do
  version "2.2.0"
  sha256 "974ad095f5077cba88a22b8a8f9e322a744a2641d03013d1ef7fcf73e267a0d8"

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

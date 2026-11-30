cask "notchthing" do
  version "2.3.0"
  sha256 "821cc6724fe7db76d1d13e95b6627ca899802272f3613cca26c9e5278ed74983"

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

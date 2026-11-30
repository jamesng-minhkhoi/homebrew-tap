cask "notchthing" do
  version "2.2.1"
  sha256 "0051d1095eeb2fb051d670c4207d52c41d957f2d46e94b0f77d0633cac85f0b0"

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

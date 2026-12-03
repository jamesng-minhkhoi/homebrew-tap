cask "notchthing" do
  version "2.4.4"
  sha256 "172717ddfb68bfeea7f8be7112e5eaf63d5783c85992d1b5c5a2b160414eebfd"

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

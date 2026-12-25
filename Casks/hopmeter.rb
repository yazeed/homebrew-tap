cask "hopmeter" do
  version "1.1.1"
  sha256 "2ff643262bed364ba8005a3c080555a96eb9008d167e7574846f14efa8ffc129"

  url "https://download.hopmeter.com/Hopmeter-#{version}.dmg"
  name "Hopmeter"
  desc "Menu bar app that shows which hop of your connection is failing"
  homepage "https://hopmeter.com/"

  livecheck do
    url "https://download.hopmeter.com/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :sequoia

  app "Hopmeter.app"

  uninstall launchctl: "com.hopmeter.Hopmeter.helper",
            quit:      "com.hopmeter.Hopmeter"

  # The Pro license stays in the login keychain (service com.hopmeter.Hopmeter.license), so a reinstall keeps Pro.
  zap trash: [
    "~/Library/Caches/com.hopmeter.Hopmeter",
    "~/Library/HTTPStorages/com.hopmeter.Hopmeter",
    "~/Library/Preferences/com.hopmeter.Hopmeter.plist",
  ]
end

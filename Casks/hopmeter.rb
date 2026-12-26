cask "hopmeter" do
  version "1.1.6"
  sha256 "d51ccc06c8ccd342e57021748a065f0a6229b4f3e6b08d33208e509eaac622c5"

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

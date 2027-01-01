cask "hopmeter" do
  version "1.3.4"
  sha256 "0dfc03baa91b6945cbede81ef05dbb5c336be35f02b40088308a99799c4b9e52"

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

cask "hopmeter" do
  version "1.3.0"
  sha256 "3842721a9a2dbeed9df753f5a9e9a318e0f32cf322e44c8ef9ce59255c7cd3bc"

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

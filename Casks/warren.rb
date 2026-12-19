cask "warren" do
  version "1.2.1"
  sha256 "82699dd27d2ebe4dbb5d0d254ec6f8ac34cadfe80fe73f550f8c2b784d84f503"

  url "https://github.com/siveesh/warren/releases/download/v#{version}/Warren-#{version}.dmg"
  name "Warren"
  desc "Cleanup, uninstaller, storage insight, Homebrew and menu bar monitoring"
  homepage "https://github.com/siveesh/warren"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates false
  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "Warren.app"

  uninstall launchctl: "com.siveesh.skmole.privilegedhelper",
            quit:      [
              "com.siveesh.skmole",
              "com.siveesh.skmole.menubar",
            ]

  zap trash: [
    "~/Library/Application Support/SK Mole",
    "~/Library/Group Containers/MURZTM33SD.com.siveesh.skmole",
    "~/Library/Preferences/com.siveesh.skmole.plist",
  ]

  caveats <<~EOS
    This release is Developer ID-signed but is not notarized.
    macOS may ask you to confirm the first launch of a downloaded copy.
    Warren's privileged helper needs your approval once in System Settings > General > Login Items & Extensions.
  EOS
end

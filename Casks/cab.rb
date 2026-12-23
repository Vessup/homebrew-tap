cask "cab" do
  # The release workflow in Vessup/cab rewrites these two lines; keep each on
  # one line in this form.
  version "1.12.0"
  sha256 "f0f39a71fae568c254ec317ed4898cb663974782eedb6bb89d867dcf042a441f"

  url "https://github.com/Vessup/homebrew-tap/releases/download/cab-v#{version}/Cab.dmg"
  name "Cab"
  desc "Command-Tab switcher, launcher and window manager"
  homepage "https://cablauncher.com/"

  livecheck do
    url :url
    regex(/^cab-v?(\d+(?:\.\d+)+)$/i)
    strategy :github_releases
  end

  auto_updates true
  depends_on macos: :sonoma

  app "Cab.app"

  uninstall quit: "com.cablauncher.cab"

  zap trash: [
    "~/Library/Application Support/Cab",
    "~/Library/Application Support/com.cablauncher.cab",
    "~/Library/Application Support/com.vessupventures.cab",
    "~/Library/Caches/Cab",
    "~/Library/Caches/com.cablauncher.cab",
    "~/Library/Caches/com.vessupventures.cab",
    "~/Library/HTTPStorages/com.cablauncher.cab",
    "~/Library/HTTPStorages/com.vessupventures.cab",
    "~/Library/Preferences/com.cablauncher.cab.plist",
    "~/Library/Preferences/com.vessupventures.cab.plist",
    "~/Library/Saved Application State/com.cablauncher.cab.savedState",
    "~/Library/Saved Application State/com.vessupventures.cab.savedState",
  ]
end

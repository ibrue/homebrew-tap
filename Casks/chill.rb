cask "chill" do
  version "1.0.0"
  sha256 "d331f58e37a172324ac07d0c153b6703903985dcbe690627607024d1bb9deb80"

  url "https://github.com/ibrue/chill/releases/download/v#{version}/Chill-v#{version}.pkg",
      verified: "github.com/ibrue/chill/"
  name "Chill"
  desc "Smart fan control for Apple Silicon"
  homepage "https://github.com/ibrue/chill"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :sonoma"
  depends_on arch: :arm64

  pkg "Chill-v#{version}.pkg"

  uninstall launchctl: "com.chill.helper",
            quit:      "com.chill.app",
            pkgutil:   "com.chill.installer"

  zap trash: [
    "~/Library/Preferences/com.chill.app.plist",
    "~/Library/Preferences/com.chill.shared.plist",
  ]
end

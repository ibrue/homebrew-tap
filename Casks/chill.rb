cask "chill" do
  version "1.0.1"
  sha256 "b4763ed324546ce0e0843daa92bf1e51aaf8fddaed6b18cb5b1cb5b971d35fc0"

  url "https://github.com/ibrue/chill/releases/download/v#{version}/Chill-v#{version}.pkg"
  name "Chill"
  desc "Smart fan control for Apple Silicon"
  homepage "https://github.com/ibrue/chill"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma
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

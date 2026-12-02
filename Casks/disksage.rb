cask "disksage" do
  version "0.3.0"
  sha256 "9051363ab83507f927e83186e8621eb00e5f962d70a3cafcdff01b0065e32d09"

  url "https://github.com/Abdo-codes/DiskSage/releases/download/v#{version}/DiskSage-#{version}.zip"
  name "DiskSage"
  desc "Safe macOS menu bar app for reclaiming developer disk space"
  homepage "https://github.com/Abdo-codes/DiskSage"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :sonoma"

  app "DiskSage.app"
  binary "#{appdir}/DiskSage.app/Contents/MacOS/DiskSage", target: "disksage"

  uninstall quit: "com.abdoeaita.DiskSage"

  zap trash: [
    "~/.config/disksage",
    "~/Library/Application Support/DiskSage",
    "~/Library/Logs/DiskSage",
    "~/Library/Preferences/com.abdoeaita.DiskSage.plist",
  ]
end

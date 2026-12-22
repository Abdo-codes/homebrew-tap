cask "nightcap" do
  version "1.1.1"
  sha256 "3c4b937e3ec85cee0434fc9235031094008fcfc80d8caf8b1a3b9b0156dfd41e"

  url "https://github.com/Abdo-codes/Nightcap/releases/download/v#{version}/Nightcap-#{version}.zip"
  name "Nightcap"
  desc "Keep your Mac awake while specific apps are running"
  homepage "https://github.com/Abdo-codes/Nightcap"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :sonoma"

  app "Nightcap.app"

  uninstall quit: "com.abdocodes.nightcap"

  zap trash: [
    "~/Library/Containers/com.abdocodes.nightcap",
    "~/Library/Preferences/com.abdocodes.nightcap.plist",
  ]
end

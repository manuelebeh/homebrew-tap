cask "tidymac" do
  version "1.0.0"
  sha256 "623da1e53c889c37188f6f8be069eb32089d9baf59cf77d03043cc45afbe32ba"

  url "https://github.com/manuelebeh/TidyMac/releases/download/v#{version}/TidyMac-#{version}.zip"
  name "TidyMac"
  desc "Clean up, protect and speed up your computer"
  homepage "https://github.com/manuelebeh/TidyMac"

  livecheck do
    url :url
    strategy :github_latest
  end

  # TidyMac updates itself.
  auto_updates true
  depends_on macos: :ventura

  app "TidyMac.app"
  binary "#{appdir}/TidyMac.app/Contents/Helpers/tidymac"

  zap trash: [
    "~/.local/bin/tidymac",
    "~/Library/Application Support/TidyMac",
    "~/Library/Caches/io.github.manuelebeh.TidyMac",
    "~/Library/HTTPStorages/io.github.manuelebeh.TidyMac",
    "~/Library/Preferences/dev.local.TidyMac.plist",
    "~/Library/Preferences/io.github.manuelebeh.TidyMac.plist",
    "~/Library/Saved Application State/io.github.manuelebeh.TidyMac.savedState",
  ]
end

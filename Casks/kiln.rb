cask "kiln" do
  arch arm: "apple-silicon", intel: "intel"

  version "0.1.0"
  sha256 arm:   "95d27e5518d979bae7caab23143e6cfa557929466c877b64efbe37b74215164a",
         intel: "8fc6407e505e9a7a4436aad7a859479fe2438e9ee219de0e5d9384bfed662f8a"

  url "https://github.com/ericwb/kiln/releases/download/v#{version}/Kiln-#{version}-#{arch}.dmg"
  name "Kiln"
  desc "Text editor in the style of Sublime Text"
  homepage "https://github.com/ericwb/kiln"

  depends_on macos: :sequoia

  app "Kiln.app"
  binary "#{appdir}/Kiln.app/Contents/Resources/bin/kiln"

  zap trash: [
    "~/Library/Application Support/Kiln",
    "~/Library/Preferences/dev.kiln.Kiln.plist",
  ]

  caveats <<~CAVEATS
    Kiln isn't notarized, so macOS blocks it until you clear the download quarantine:
      xattr -dr com.apple.quarantine "#{appdir}/Kiln.app"
  CAVEATS
end

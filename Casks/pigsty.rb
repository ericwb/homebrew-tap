cask "pigsty" do
  arch arm: "apple-silicon", intel: "intel"

  version "0.3.0"
  sha256 arm:   "27565b25cb9ba92093a0a8faf8393b6f58c45fde45c6b311301b3bd79b42d854",
         intel: "d0d6bb688c8a4691ea79ff1c23d33f98b55940ca0cd5f3f0a765a28bc36ee51b"

  url "https://github.com/ericwb/pigsty/releases/download/v#{version}/Pigsty-#{version}-#{arch}.dmg"
  name "Pigsty"
  desc "Shows which processes and files are hogging your CPU, memory and disk"
  homepage "https://github.com/ericwb/pigsty"

  depends_on macos: :sequoia

  app "Pigsty.app"

  zap trash: "~/Library/Preferences/dev.securesauce.pigsty.plist"

  caveats <<~CAVEATS
    Pigsty isn't notarized, so macOS blocks it until you clear the download quarantine:
      xattr -dr com.apple.quarantine "#{appdir}/Pigsty.app"
  CAVEATS
end

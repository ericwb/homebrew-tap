cask "pigsty" do
  arch arm: "apple-silicon", intel: "intel"

  version "0.3.1"
  sha256 arm:   "5f5ea2e29741987ae0417b2df90b3fa0a54d8bc78a69423750417daae5453078",
         intel: "cc4c4850141c22ca824a58af9878b86a498905d92fb007adde717d8fa84e799d"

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

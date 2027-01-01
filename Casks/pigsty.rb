cask "pigsty" do
  arch arm: "apple-silicon", intel: "intel"

  version "0.2.1"
  sha256 arm:   "c708c02fd55b19a51d36b7c659544390d562a8034b59169b16aee9e7e2ad6f2e",
         intel: "75532e2a216ed07af0c49b393637e4cfdefc96a5afffaaebdba6b5ece6525b1d"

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

cask "pigsty" do
  arch arm: "apple-silicon", intel: "intel"

  version "0.2.0"
  sha256 arm:   "d480017da9b3e929bd1e94e8206f87d17236017ec70c191eb6d746baa7fa45dd",
         intel: "1d559c1a940fe8816cc19a09f5e836c2de722c96e052941a85ad39b70937659e"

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

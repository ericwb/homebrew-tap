cask "pigsty" do
  arch arm: "apple-silicon", intel: "intel"

  version "0.1.1"
  sha256 arm:   "2f7b8a29954db28b6685ee66547ea1a4c36833f58f1e7b606e600c2643748d82",
         intel: "c69ff67e3af860ff9146b2446ee4500614d042dbe69abdc888ca87f8dee844a4"

  url "https://github.com/ericwb/pigsty/releases/download/v#{version}/Pigsty-#{version}-#{arch}.dmg"
  name "Pigsty"
  desc "Shows which processes and files are hogging your memory and disk"
  homepage "https://github.com/ericwb/pigsty"

  depends_on macos: :sequoia

  app "Pigsty.app"

  zap trash: "~/Library/Preferences/dev.securesauce.pigsty.plist"

  caveats <<~CAVEATS
    Pigsty isn't notarized, so macOS blocks it until you clear the download quarantine:
      xattr -dr com.apple.quarantine "#{appdir}/Pigsty.app"
  CAVEATS
end

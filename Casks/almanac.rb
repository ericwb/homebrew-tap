cask "almanac" do
  arch arm: "apple-silicon", intel: "intel"

  version "0.2.1"
  sha256 arm:   "195e5bf4cc7551264201acd7b4f7bfd14549d2c1859a5a50edf94df80d927dd7",
         intel: "5c984163b13037a4302be6f66bedbc9863a0a1dc2c30b4ff7054fc0143dd3f74"

  url "https://github.com/ericwb/almanac/releases/download/v#{version}/Almanac-#{version}-#{arch}.dmg"
  name "Almanac"
  desc "Calendar that shows the weather on every day"
  homepage "https://github.com/ericwb/almanac"

  depends_on macos: :sequoia

  app "Almanac.app"

  zap trash: [
    "~/Library/Application Scripts/dev.securesauce.almanac",
    "~/Library/Containers/dev.securesauce.almanac",
  ]

  caveats <<~CAVEATS
    Almanac isn't notarized, so macOS blocks it until you clear the download quarantine:
      xattr -dr com.apple.quarantine "#{appdir}/Almanac.app"
  CAVEATS
end

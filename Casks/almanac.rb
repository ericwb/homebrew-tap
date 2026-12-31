cask "almanac" do
  arch arm: "apple-silicon", intel: "intel"

  version "0.2.2"
  sha256 arm:   "6da57496fd6f29e010536d9723715d2fd1930562ad6ca57f23943d3f88a3ecb5",
         intel: "7065f79465230ac6afe290aad94eb119cafb1e8683beb92a211d543dd4119791"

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

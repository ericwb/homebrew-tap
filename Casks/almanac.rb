cask "almanac" do
  arch arm: "apple-silicon", intel: "intel"

  version "0.2.4"
  sha256 arm:   "71166d1e8b8752a9c6a9eea735f22b1d751354bbe9bcac3a69bd73c82cfed85c",
         intel: "1cd78431e9839b0442cc0d300c910fb47ff7eb36f14fe9c193fb9d70caa37e18"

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

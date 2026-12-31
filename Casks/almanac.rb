cask "almanac" do
  arch arm: "apple-silicon", intel: "intel"

  version "0.2.3"
  sha256 arm:   "39a6ce1b6c94262d78d2151957e6246216b3417c086170ab7449e279fe47a816",
         intel: "78677632b405afff58e95c594c60ed4ce10880b8916b37a7e2df3aa38a489558"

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

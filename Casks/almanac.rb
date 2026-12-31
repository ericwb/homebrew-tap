cask "almanac" do
  arch arm: "apple-silicon", intel: "intel"

  version "0.2.0"
  sha256 arm:   "5609b587cd4013099b175c14b08f7b3f122b4fae44ed9c6c93a954df66cbf0d2",
         intel: "35bd583d0298a9a32f41fbaa7f3edbb4f00fc904a4f20c6b1444510febbe273b"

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

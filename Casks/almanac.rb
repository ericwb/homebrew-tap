cask "almanac" do
  arch arm: "apple-silicon", intel: "intel"

  version "0.3.0"
  sha256 arm:   "5cb76494d57acb82364547210b9081c690f5c4c0d486a154e5e7a2bb1b1ab644",
         intel: "d23da283dbf1c1f6004ecc18388fda321d74141fa098ce8ee3bc7df2148445cd"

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

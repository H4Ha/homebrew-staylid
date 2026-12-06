cask "staylid" do
  version "1.2.2"
  sha256 "a8258545063fda1aa4b586470c16c1ec1838a6d3809fdf6c9320b45604e226ff"

  url "https://github.com/H4Ha/StayLid/releases/download/v#{version}/StayLid_v#{version}.dmg"
  name "StayLid"
  desc "Keep your MacBook running safely with the lid closed and the display off"
  homepage "https://github.com/H4Ha/StayLid"

  depends_on macos: :big_sur

  app "StayLid.app"
  binary "#{appdir}/StayLid.app/Contents/MacOS/StayLid", target: "staylid"

  zap trash: [
    "~/Library/Application Support/StayLid",
    "~/Library/Logs/StayLid.log",
    "~/Library/Logs/StayLid.log.old",
    "~/Library/Preferences/io.github.h4ha.staylid.plist",
  ]
end

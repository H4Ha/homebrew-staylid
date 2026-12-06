cask "staylid" do
  version "1.2.1"
  sha256 "c4865a4f49560ea63a30d887a073f94e18a699ce40136937c49a58abb4450f50"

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

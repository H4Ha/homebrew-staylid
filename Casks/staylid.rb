cask "staylid" do
  version "1.2.0"
  sha256 "0f40dae8760148a20a36bf9d6935657594cc722e0cbfef53bcf1ba163518e7c4"

  url "https://github.com/H4Ha/StayLid/releases/download/v#{version}/StayLid_v#{version}.dmg"
  name "StayLid"
  desc "Keep your MacBook running safely with the lid closed and the display off"
  homepage "https://github.com/H4Ha/StayLid"

  depends_on macos: ">= :big_sur"

  app "StayLid.app"
  binary "#{appdir}/StayLid.app/Contents/MacOS/StayLid", target: "staylid"

  zap trash: [
    "~/Library/Application Support/StayLid",
    "~/Library/Logs/StayLid.log",
    "~/Library/Logs/StayLid.log.old",
    "~/Library/Preferences/io.github.h4ha.staylid.plist",
  ]
end

cask "otis" do
  version "0.0.1"
  sha256 "61662f64cc304292a7901f542db782ed72e71f6b4f7f3968eab3ac314a0fe992"

  url "https://github.com/HeavyETL/otis-releases/releases/download/v#{version}/Otis-#{version}-macos-arm64.dmg"
  name "Otis"
  desc "On-device dictation"
  homepage "https://github.com/HeavyETL/otis-releases"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  auto_updates true

  app "Otis.app"

  zap trash: "~/Library/Preferences/dev.szup.otis.plist"
end

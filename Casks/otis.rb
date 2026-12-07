cask "otis" do
  version "0.0.1"
  sha256 "707ce2c6445e3be3d5f34fa91e4b598b853a855c448cb225c5326b90210bbd63"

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

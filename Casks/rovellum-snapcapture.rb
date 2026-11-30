cask "rovellum-snapcapture" do
  version "1.2.233,405"
  sha256 "1a6dc5280e0dd68f6d7993725f17459c9334357847389a220a9ee8190e34bb30"

  url "https://rovellum.com/download/Rovellum-SnapCapture-#{version.csv.first}-#{version.csv.second}.dmg"
  name "SnapCapture"
  desc "Screenshot, annotation, OCR and screen recording app"
  homepage "https://rovellum.com/"

  depends_on macos: :sonoma

  livecheck do
    url "https://rovellum.com/updates/macos.json"
    strategy :json do |json|
      version = json["version"].to_s
      match = version.match(/(\d+(?:\.\d+)+)\s*\(build\s*(\d+)\)/i)
      "#{match[1]},#{match[2]}" if match
    end
  end

  app "SnapCapture.app"

  uninstall quit: "com.rovellum.snapcapture"

  zap trash: [
    "~/Library/Application Support/Rovellum",
    "~/Library/Preferences/com.rovellum.snapcapture.plist",
  ]
end

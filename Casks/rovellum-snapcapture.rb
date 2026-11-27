cask "rovellum-snapcapture" do
  version "1.2.213,386"
  sha256 "7e0fa59f0692dea9a0f501105c7fc6c04a52f7fdd170cd931a0dd79cb6c4e49f"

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

cask "pika" do
  version "0.9.0"
  sha256 "4e1780f066916a0372525057ba287fd19ef9e82ec987fa247dab2d5ffcb8c741"

  url "https://github.com/minhuw/pika/releases/download/v#{version}/pika-#{version}-arm64.dmg"
  name "Pika"
  desc "Desktop workspace and control plane for Pi coding-agent workflows"
  homepage "https://github.com/minhuw/pika"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: ">= :ventura"

  app "pika.app"

  uninstall quit: "dev.pika.desktop"

  zap trash: [
    "~/Library/Application Support/pika",
    "~/Library/Caches/dev.pika.desktop",
    "~/Library/Caches/dev.pika.desktop.ShipIt",
    "~/Library/HTTPStorages/dev.pika.desktop",
    "~/Library/Preferences/dev.pika.desktop.plist",
    "~/Library/Saved Application State/dev.pika.desktop.savedState",
  ]
end

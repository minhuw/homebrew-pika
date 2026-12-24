cask "pika" do
  version "0.9.1"
  sha256 "44b9fe706ce9e1ebecd15245e09ffa821ce614997573e33842616d84be0b611d"

  url "https://github.com/minhuw/pika/releases/download/v#{version}/pika-#{version}-arm64.dmg"
  name "Pika"
  desc "Desktop workspace and control plane for Pi coding-agent workflows"
  homepage "https://github.com/minhuw/pika"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "pika.app"

  uninstall quit: "dev.pika.desktop"

  zap trash: [
        "~/Library/Application Support/@pika/desktop",
        "~/Library/Application Support/Pika",
        "~/Library/Caches/dev.pika.desktop",
        "~/Library/Caches/dev.pika.desktop.ShipIt",
        "~/Library/HTTPStorages/dev.pika.desktop",
        "~/Library/Preferences/dev.pika.desktop.plist",
        "~/Library/Saved Application State/dev.pika.desktop.savedState",
      ],
      rmdir: "~/Library/Application Support/@pika"
end

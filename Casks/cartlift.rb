cask "cartlift" do
  version "0.2.1"
  sha256 "532c2ff0e55f4c74d04b77d1f1b1c8af305b06f370f03a75b1ea644b8abdf885"

  url "https://github.com/Mindus1/cartlift/releases/download/v#{version}/Cartlift-v#{version}-macos-universal.dmg"
  name "Cartlift"
  desc "Extracts and converts Nintendo Switch game packages"
  homepage "https://github.com/Mindus1/cartlift"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :sequoia

  app "Cartlift.app"

  zap trash: [
    "~/Library/Application Support/Cartlift",
    "~/Library/Caches/io.github.mindus1.cartlift",
    "~/Library/HTTPStorages/io.github.mindus1.cartlift",
    "~/Library/Preferences/io.github.mindus1.cartlift.plist",
    "~/Library/Saved Application State/io.github.mindus1.cartlift.savedState",
  ]

  caveats <<~EOS
    Cartlift isn't registered with Apple, so macOS refuses to open it until you
    allow it. Try to open it once, then go to
      System Settings > Privacy & Security
    and click "Open Anyway" next to Cartlift.
  EOS
end

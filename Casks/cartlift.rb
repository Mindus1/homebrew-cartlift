cask "cartlift" do
  version "0.1.3"
  sha256 "d1ad251fd77d7d8ee75cbf0359ee494b949b3e4da5c21c3158e01ee0ab3d71ba"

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

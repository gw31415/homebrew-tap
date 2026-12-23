cask "parla" do
  version "0.0.30"
  sha256 "812ffdc7918f5ee43f038e72b173384324af7117bcd6c6c4ac49eec5ca38fed8"

  url "https://github.com/oscarbc96/parla/releases/download/desktop-v#{version}/Parla-#{version}-macos-arm64.dmg"
  name "Parla"
  desc "Unofficial native desktop client for Slack"
  homepage "https://oscarbc96.github.io/parla/"

  livecheck do
    url "https://github.com/oscarbc96/parla.git"
    regex(/^desktop-v(\d+(?:\.\d+)+)$/i)
  end

  # Parla.app installs its own signed updates, but only when the user asks.
  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Parla.app"

  zap trash: [
    "~/.config/parla",
    "~/Library/Application Support/parla",
    "~/Library/Caches/parla",
    "~/Library/LaunchAgents/Parla.plist",
  ]

  caveats <<~EOS
    Parla is an unofficial client and is not made or supported by Slack.
    It is self-signed, not notarized. If macOS blocks the first launch, open
    System Settings > Privacy & Security and click "Open Anyway".
  EOS
end

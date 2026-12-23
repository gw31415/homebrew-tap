cask "puricamera" do
  version "0.2.1"
  sha256 "3e97665c0bc7ff2c5cc6a34028d22a2819bd01010ca3fe5f7c324df9b2603c64"

  url "https://github.com/gw31415/PuriCamera/releases/download/v#{version}/PuriCamera-macos-arm64.zip"
  name "PuriCamera"
  desc "Virtual camera for iPhone face-tracked avatars"
  homepage "https://github.com/gw31415/PuriCamera"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on formula: "libusbmuxd"
  depends_on macos: :sonoma

  app "PuriCamera.app"

  caveats <<~EOS
    Requires macOS 14.4 or later and a TrueDepth iPhone running PuriCamera.
    Enable the camera extension in PuriCamera and approve it in System Settings.
  EOS
end

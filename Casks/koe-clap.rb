cask "koe-clap" do
  version "0.7.2"
  sha256 "58c10d07ffdbc24c2d4142d4758f36a69a0c05db936bc78d61ef77ea6e0652d9"

  url "https://github.com/gw31415/koe/releases/download/v#{version}/Koe-CLAP-macos-arm64.zip"
  name "Koe CLAP"
  desc "Mono voice changer for CLAP hosts"
  homepage "https://github.com/gw31415/koe"

  depends_on arch: :arm64
  depends_on macos: :sequoia

  artifact "Koe.clap", target: "~/Library/Audio/Plug-Ins/CLAP/Koe.clap"

  caveats <<~EOS
    Uses 48 kHz mono Float32. The app and driver are optional.
  EOS
end

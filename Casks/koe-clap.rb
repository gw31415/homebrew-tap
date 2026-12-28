cask "koe-clap" do
  version "0.7.0"
  sha256 "c36a80e38e45158a63d8172ff863d28f62281b8bfed463fc40a509900603ef20"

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

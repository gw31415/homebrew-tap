cask "koe-clap" do
  version "0.7.1"
  sha256 "488df9c19cccd3cdffbc6d7adf9a6cd44691cd547ef8d7aa7f4181b1d553b4d7"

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

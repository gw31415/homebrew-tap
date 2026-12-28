cask "appcapture-clap" do
  version "1.1.0"
  sha256 "af25b54d4e7a99baaaf727477103c9702fbf7532ce8c240891a82c0695a70bbb"

  url "https://github.com/gw31415/appcapture/releases/download/v#{version}/AppCapture-CLAP-macos-arm64.zip"
  name "AppCapture CLAP"
  desc "Receive selected app audio for CLAP hosts"
  homepage "https://github.com/gw31415/appcapture"

  depends_on arch: :arm64
  depends_on macos: :sequoia

  artifact "AppCapture.clap", target: "~/Library/Audio/Plug-Ins/CLAP/AppCapture.clap"

  caveats <<~EOS
    Requires gw31415/tap/appcapture and an authorized capture session.
    Requires 48 kHz stereo and explicit realtime render notification.
    Stop before bouncing, bypassing or changing routes.
  EOS
end

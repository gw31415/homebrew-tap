cask "appcapture-clap" do
  version "1.1.1"
  sha256 "8722e0647a5bbf26fbe99d719264a4b96e8b91dce26bec9ee3ae4635b5a58f58"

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

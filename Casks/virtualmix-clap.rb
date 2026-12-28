cask "virtualmix-clap" do
  version "0.2.0"
  sha256 "5d9b75ac91a2d3726a8ae261369a64a36240c8a2cecd8eff17c560a4392c1deb"

  url "https://github.com/gw31415/virtualmix/releases/download/v#{version}/VirtualMix-CLAP-macos-arm64.zip"
  name "VirtualMix CLAP"
  desc "Send and receive virtual mix audio for CLAP hosts"
  homepage "https://github.com/gw31415/virtualmix"

  depends_on arch: :arm64
  depends_on macos: :sequoia

  artifact "VirtualMix.clap", target: "~/Library/Audio/Plug-Ins/CLAP/VirtualMix.clap"

  caveats <<~EOS
    Requires the driver from gw31415/tap/virtualmix.
    Requires 48 kHz stereo and explicit realtime render notification.
    Stop before bouncing, bypassing or changing routes.
  EOS
end

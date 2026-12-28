cask "virtualmix-clap" do
  version "0.2.1"
  sha256 "c178f4f3d265a084a11b5f046c7c4bcd22f96b43057ffabe198676db530bb16b"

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

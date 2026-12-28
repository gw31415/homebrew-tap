cask "virtualmix" do
  version "0.2.0"
  sha256 "4a461b810a0ea5525c2459b07418eedcf484f8e037fdcde34671a1fad0182531"

  url "https://github.com/gw31415/virtualmix/releases/download/v#{version}/VirtualMix-macos-arm64.zip"
  name "VirtualMix"
  desc "Create low-latency virtual audio mixes"
  homepage "https://github.com/gw31415/virtualmix"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "VirtualMix/VirtualMix.app"
  artifact "VirtualMix/VirtualMix.driver", target: "/Library/Audio/Plug-Ins/HAL/VirtualMix.driver"

  postflight_steps do
    set_ownership "/Library/Audio/Plug-Ins/HAL/VirtualMix.driver", user: "root", group: "wheel"
    run "/bin/sleep", args: ["3"]
    terminate_process "coreaudiod", sudo: true, attempts: 5,
                                   failure_message: "Core Audio restart failed. Restart your Mac to load the driver."
  end

  uninstall_postflight_steps do
    terminate_process "coreaudiod", sudo: true
  end

  uninstall quit: "dev.amas.virtualmix"

  caveats <<~EOS
    Installing or removing VirtualMix restarts Core Audio and briefly interrupts audio.
    Manage mixes in VirtualMix or directly inside AudioRouter. VirtualMix can stay closed.
  EOS
end

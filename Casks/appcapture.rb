cask "appcapture" do
  version "1.0.2"
  sha256 "2e6b8cf500112aa7fd47a7e3690261f7427454e86570e3cd58ea0e7e1c607db4"

  url "https://github.com/gw31415/appcapture/releases/download/v#{version}/AppCapture-macos-arm64.zip"
  name "AppCapture"
  desc "Capture audio from selected apps as virtual microphone inputs"
  homepage "https://github.com/gw31415/appcapture"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "AppCapture/AppCapture.app"
  artifact "AppCapture/AppCapture.driver", target: "/Library/Audio/Plug-Ins/HAL/AppCapture.driver"

  postflight_steps do
    set_ownership "/Library/Audio/Plug-Ins/HAL/AppCapture.driver", user: "root", group: "wheel"
    run "/bin/sleep", args: ["3"]
    terminate_process "coreaudiod", sudo: true, attempts: 5,
                                   failure_message: "Core Audio restart failed. Restart your Mac to load the driver."
  end

  uninstall_postflight_steps do
    terminate_process "coreaudiod", sudo: true
  end

  uninstall quit: "dev.amas.appcapture"

  caveats <<~EOS
    Installing or removing AppCapture restarts Core Audio and briefly interrupts audio.
    Open AppCapture to choose which apps feed each virtual input.
  EOS
end

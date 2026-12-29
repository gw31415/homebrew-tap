cask "koe" do
  version "0.7.2"
  sha256 "8edc221aec60dc125c94443398fff4f6c3f86800f3e4c7a8cbb20d5e18d7f5f3"

  url "https://github.com/gw31415/koe/releases/download/v#{version}/Koe-macos-arm64.zip"
  name "Koe"
  desc "Real-time voice changer with a virtual microphone"
  homepage "https://github.com/gw31415/koe"

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Koe.app"
  binary "#{appdir}/Koe.app/Contents/Helpers/koe"
  artifact "Koe.driver", target: "/Library/Audio/Plug-Ins/HAL/Koe.driver"

  postflight_steps do
    set_ownership "/Library/Audio/Plug-Ins/HAL/Koe.driver", user: "root", group: "wheel"
    run "/bin/sleep", args: ["3"]
    terminate_process "coreaudiod", sudo: true, attempts: 5,
                                   failure_message: "Core Audio restart failed. Restart your Mac to load the driver."
  end

  uninstall_postflight_steps do
    terminate_process "coreaudiod", sudo: true
  end

  uninstall quit: "dev.amas.koe"

  zap trash: "~/.config/koe"

  caveats <<~EOS
    Installing or removing Koe restarts Core Audio and briefly interrupts audio.
    Route your microphone to the Koe output with AudioRouter or another router.
    Select Koe as the microphone in your calling or recording app.
  EOS
end

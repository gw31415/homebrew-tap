cask "koe" do
  version "0.1.1"
  sha256 "382c50a0f06254c4ad76d95a3fc869e2467d51237e969ff6d7b014e5ae679ef4"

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
    terminate_process "coreaudiod", sudo: true
  end

  uninstall_postflight_steps do
    terminate_process "coreaudiod", sudo: true
  end

  uninstall quit: "dev.amas.koe"

  zap trash: "~/.config/koe"

  caveats <<~EOS
    Installing or removing Koe restarts Core Audio and briefly interrupts audio.
    Select Koe as the microphone in your calling or recording app.
  EOS
end

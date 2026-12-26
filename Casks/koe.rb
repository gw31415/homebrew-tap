cask "koe" do
  version "0.2.0"
  sha256 "6a1cb23ba458ee85a0d31b6dd97e565fd13a4d0864351e0d7b4f5a6eee0537f0"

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

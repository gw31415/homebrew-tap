cask "koe" do
  version "0.4.3"
  sha256 "9ed17c48df2da4e692695699d33c7e55679642ad7e4ecb6781852641f42e4985"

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
    Route your microphone to the Koe output with AudioRouter or another router.
    Select Koe as the microphone in your calling or recording app.
  EOS
end

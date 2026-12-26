cask "audiorouter" do
  version "0.6.0"
  sha256 "2c88d10c1559f91e17b237fed2d94718508152b92e9d8824bed7720792904263"

  url "https://github.com/gw31415/audiorouter/releases/download/v#{version}/AudioRouter-macos-arm64.zip"
  name "AudioRouter"
  desc "Route and mix audio with virtual loopback devices and a local dashboard"
  homepage "https://github.com/gw31415/audiorouter"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "AudioRouter/AudioRouter.app"
  binary "#{appdir}/AudioRouter.app/Contents/MacOS/audiorouter"
  binary "#{appdir}/AudioRouter.app/Contents/MacOS/audiorouter-dashboard"
  bash_completion "AudioRouter/completions/audiorouter.bash"
  zsh_completion "AudioRouter/completions/audiorouter.zsh"
  fish_completion "AudioRouter/completions/audiorouter.fish"
  artifact "AudioRouter/AudioRouter.driver", target: "/Library/Audio/Plug-Ins/HAL/AudioRouter.driver"

  postflight_steps do
    set_ownership "/Library/Audio/Plug-Ins/HAL/AudioRouter.driver", user: "root", group: "wheel"
    # During upgrades, let Core Audio finish restarting after the old driver was removed.
    run "/bin/sleep", args: ["3"]
    terminate_process "coreaudiod", sudo: true, attempts: 5,
                                   failure_message: "Core Audio restart failed. Restart your Mac to load the driver."
  end

  uninstall_postflight_steps do
    terminate_process "coreaudiod", sudo: true
  end

  caveats <<~EOS
    Installing or removing AudioRouter restarts Core Audio and briefly interrupts audio.
    Open AudioRouter.app or run audiorouter dashboard to configure routes.
    If upgrading from a standalone service, close the old dashboard and run
    audiorouter service restart. For login startup, run audiorouter service enable
    again to register the bundled executable.
  EOS
end

cask "audiorouter" do
  version "0.5.0"
  sha256 "e8096dfa81ca961352531c8c7edfa766c5279d167010706168386beed00bbdb1"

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

  binary "AudioRouter/audiorouter"
  bash_completion "AudioRouter/completions/audiorouter.bash"
  zsh_completion "AudioRouter/completions/audiorouter.zsh"
  fish_completion "AudioRouter/completions/audiorouter.fish"
  artifact "AudioRouter/AudioRouter.driver", target: "/Library/Audio/Plug-Ins/HAL/AudioRouter.driver"

  postflight_steps do
    set_ownership "/Library/Audio/Plug-Ins/HAL/AudioRouter.driver", user: "root", group: "wheel"
    terminate_process "coreaudiod", sudo: true
  end

  uninstall_postflight_steps do
    terminate_process "coreaudiod", sudo: true
  end

  caveats <<~EOS
    Installing or removing AudioRouter restarts Core Audio and briefly interrupts audio.
    Run audiorouter dashboard to add virtual devices and configure routes.
  EOS
end

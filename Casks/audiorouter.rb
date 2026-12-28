cask "audiorouter" do
  version "0.15.0"
  sha256 "1c3e4650eb5ec0bdd142337fb360b6e19c4a25e56a56b10461dbfdce4823ef97"

  url "https://github.com/gw31415/audiorouter/releases/download/v#{version}/AudioRouter-macos-arm64.zip"
  name "AudioRouter"
  desc "Route and mix audio with a local dashboard and optional device providers"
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

  caveats <<~EOS
    Install gw31415/tap/virtualmix for virtual mixes, including microphone-only devices.
    Before upgrading from 0.8 or earlier, run scripts/preserve-mix-uids.py from
    the new AudioRouter source while your current mixes are still running.
    The upgrade removes the old HAL driver. VirtualMix 0.1.1 or later can
    keep the saved Core Audio UIDs.
    https://github.com/gw31415/audiorouter/blob/v#{version}/scripts/preserve-mix-uids.py
    Open AudioRouter.app or run audiorouter dashboard to configure routes.
    If upgrading from a standalone service, close the old dashboard and run
    audiorouter service restart. For login startup, run audiorouter service enable
    again to register the bundled executable.
  EOS
end

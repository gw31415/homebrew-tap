cask "audiorouter" do
  version "0.9.0"
  sha256 "0b1315f73af0436bf1ba3cc5b64676f74ef2f7701d8a24ea9a1c2b69d77edeb3"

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
    When upgrading from 0.8 or earlier, the old HAL driver is removed.
    Open AudioRouter.app or run audiorouter dashboard to configure routes.
    If upgrading from a standalone service, close the old dashboard and run
    audiorouter service restart. For login startup, run audiorouter service enable
    again to register the bundled executable.
  EOS
end

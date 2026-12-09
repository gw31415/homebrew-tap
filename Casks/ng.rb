cask "ng" do
  # version and sha256 are rewritten by gw31415/ng's release-macos.yml after
  # each nightly build: version is the build's short commit hash.
  version "dc31b040cd1e"
  sha256 "d4c47c3fdaec0e4cea638f365b6246fac8bfb53d5c0e6f5d814d6b1bc978de00"

  url "https://github.com/gw31415/ng/releases/download/nightly/ng-macos-arm64-#{version}.zip"
  name "ng"
  desc "Neovim GUI client (unofficial nightly build)"
  homepage "https://github.com/gw31415/ng"

  depends_on arch: :arm64
  depends_on formula: %w[fontconfig freetype neovim sdl3]
  depends_on :macos

  app "ng.app"

  caveats <<~EOS
    This macOS build of ng is unofficial and lives only in gw31415/ng.
    Please do not report macOS problems to Shougo/ng.

    It is a rolling nightly build; its version is the commit hash it was
    built from, so a plain `brew upgrade` picks up new builds.

    ng.app starts nvim from a zsh login shell, so nvim must be on the
    PATH that "zsh -l" sets up.
  EOS
end

cask "ng" do
  # version and sha256 are rewritten by gw31415/ng's release-macos.yml after
  # each nightly build: version is the build's short commit hash.
  version "7d95d067cee7"
  sha256 "dba0e20f681bd17194f0deaf8db75a76fb41d00159ec370786ba1ff558e28dfc"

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

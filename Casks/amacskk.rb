cask "amacskk" do
  version :latest
  sha256 :no_check

  url "https://github.com/gw31415/amacSKK/releases/latest/download/amacSKK.zip"
  name "amacSKK"
  desc "SKK input method using neoskkd (unofficial fork of macSKK)"
  homepage "https://github.com/gw31415/amacSKK"

  depends_on macos: ">= :ventura"

  input_method "amacSKK.app"

  uninstall quit: "io.github.gw31415.inputmethod.amacSKK"

  zap trash: [
    "~/.config/amacskk",
    "~/Library/Containers/io.github.gw31415.inputmethod.amacSKK",
  ]

  caveats <<~EOS
    amacSKK is an unofficial fork of macSKK that lives only in gw31415/amacSKK.
    Please do not report its problems to mtgto/macSKK.

    It looks words up in neoskkd (https://github.com/gw31415/neoskkd), which
    must be running. Settings are read from ~/.config/amacskk/config.toml.

    After the first install, add amacSKK in System Settings > Keyboard >
    Input Sources. Its input menu says when a newer release is out; then:
      brew upgrade --cask --greedy-latest amacskk
  EOS
end

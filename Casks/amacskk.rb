cask "amacskk" do
  version "2.23.2,12"
  sha256 "052dd67604de61a36944f9af698fe38a3bea3dde62aa2f339e0368239fd77a0a"

  url "https://github.com/gw31415/amacSKK/releases/download/amacSKK-#{version.csv.first}-#{version.csv.second}/amacSKK.zip"
  name "amacSKK"
  desc "SKK input method using neoskkd (unofficial fork of macSKK)"
  homepage "https://github.com/gw31415/amacSKK"

  # gw31415/amacSKK's release workflow pushes version and sha256 here.
  livecheck do
    url :url
    regex(/^amacSKK[._-]v?(\d+(?:\.\d+)+)[._-](\d+)$/i)
    strategy :github_latest do |json, regex|
      match = json["tag_name"]&.match(regex)
      next if match.blank?

      "#{match[1]},#{match[2]}"
    end
  end

  depends_on macos: :ventura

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
    Input Sources. Its input menu says when a newer build is out; then:
      brew upgrade --cask amacskk
  EOS
end

class Biro < Formula
  desc "Highlight source code and unified diffs in the terminal"
  homepage "https://github.com/gw31415/biro"
  url "https://github.com/gw31415/biro/releases/download/v0.1.2/biro-0.1.2-aarch64-apple-darwin.tar.gz"
  sha256 "57a25dc18f576ffccf3c5286d25d7ffac80f3bdf89858e70129627798c3fdddf"
  license "GPL-3.0-only"

  depends_on arch: :arm64
  depends_on macos: :sequoia

  def install
    bin.install "biro"
    prefix.install "LICENSE"
    pkgshare.install "notices"
  end

  test do
    diff = <<~DIFF
      --- old
      +++ new
      @@ -1 +1 @@
      -red
      +blue
    DIFF
    output = pipe_output("#{bin}/biro -l diff --color=always", diff, 0)
    assert_includes output, "\e[31m-"
    assert_includes output, "\e[32m+"
    assert_equal diff, pipe_output("#{bin}/biro --color=never", diff, 0)
  end
end

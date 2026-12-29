class Glyph < Formula
  desc "Cross-platform markdown viewer"
  homepage "https://glyph-md.github.io"
  license "MIT"
  version "0.30.0"

  # url/sha256 must be defined at the top level so the formula parses on every
  # platform (otherwise macOS taps fail with "formula requires at least a URL").
  # `depends_on :linux` is what keeps this Linux-only at install time.
  if Hardware::CPU.arm?
    url "https://github.com/hamidfzm/glyph/releases/download/v0.30.0/Glyph_0.30.0_arm64.deb"
    sha256 "e8a597d55d2c6410fe778c2d73f034b4e5b708d7cf65f5caffa07cd15e57e9cb"
  else
    url "https://github.com/hamidfzm/glyph/releases/download/v0.30.0/Glyph_0.30.0_amd64.deb"
    sha256 "2154fdbe21e8cabbda70765457d7a4c8ec580015738740153e4c273b09166221"
  end

  depends_on :linux

  def install
    # Extract binary from deb
    system "ar", "x", cached_download
    system "tar", "xf", "data.tar.gz"
    bin.install Dir["usr/bin/*"]
    # The media guard, which the app looks for in ../lib/Glyph from its binary.
    (lib/"Glyph").install "usr/lib/Glyph/webkit-extensions"
    share.install Dir["usr/share/*"]
  end

  def caveats
    <<~EOS
      Glyph links against the system WebKitGTK and GTK 3 libraries, which
      Homebrew does not provide. Install them with your distro's package
      manager, e.g. on Debian/Ubuntu:
        sudo apt install libwebkit2gtk-4.1-0 libgtk-3-0
    EOS
  end

  test do
    assert_match "glyph", shell_output("#{bin}/glyph --version")
  end
end

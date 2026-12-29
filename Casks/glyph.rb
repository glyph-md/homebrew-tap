cask "glyph" do
  version "0.30.0"
  sha256 "51f8560af4d7b1c1805646291b4e84b0b61b7f60e551293759e657ecdbd35eda"

  url "https://github.com/hamidfzm/glyph/releases/download/v#{version}/Glyph_#{version}_universal.dmg"
  name "Glyph"
  desc "Cross-platform markdown viewer"
  homepage "https://glyph-md.github.io/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :macos

  app "Glyph.app"
  binary "#{appdir}/Glyph.app/Contents/MacOS/Glyph", target: "glyph"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-cr", "{{appdir}}/Glyph.app"]
  end

  zap trash: [
    "~/Library/Application Support/com.hamidfzm.glyph",
    "~/Library/Caches/com.hamidfzm.glyph",
    "~/Library/Preferences/com.hamidfzm.glyph.plist",
  ]
end

cask "qiexuxing" do
  version "0.2.0"
  sha256 "7545ee43b4c429eb02054f8fec9091b8c8b4b51910242950f7d4f20bf175fff1"

  url "https://github.com/fred2045/qiexuxing/releases/download/v#{version}/QieXuXing-#{version}-arm64.zip"
  name "QieXuXing"
  desc "Offline macOS menu-bar app that reminds you to rest after continuous work"
  homepage "https://github.com/fred2045/qiexuxing"

  depends_on macos: :sonoma
  depends_on arch: :arm64

  app "QieXuXing.app"

  # Ad-hoc signed, not notarized: Homebrew cannot clear quarantine for us,
  # so strip the flag after install or Gatekeeper will block first launch.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/QieXuXing.app"]
  end

  # LSUIElement app: no Dock icon appears after install.
  caveats do
    <<~EOS
      QieXuXing lives in the menu bar (no Dock icon). Start it with:

        open -a QieXuXing

      To update later: brew upgrade --cask qiexuxing
    EOS
  end
end

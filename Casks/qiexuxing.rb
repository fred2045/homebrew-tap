cask "qiexuxing" do
  version "0.1.0"
  sha256 "fda977014c39c3db34acd1dca3574419a0aaa8f0ef712e872fc0753d756dac67"

  url "https://github.com/fred2045/qiexuxing/releases/download/v#{version}/QieXuXing-#{version}-arm64.zip"
  name "QieXuXing"
  desc "Offline macOS menu-bar app that reminds you to rest after continuous work"
  homepage "https://github.com/fred2045/qiexuxing"

  depends_on macos: ">= :sonoma"
  depends_on arch: :arm64

  app "QieXuXing.app"

  # Ad-hoc signed, not notarized: Homebrew cannot clear quarantine for us,
  # so strip the flag after install or Gatekeeper will block first launch.
  postflight do
    system_command "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "#{appdir}/QieXuXing.app"]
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

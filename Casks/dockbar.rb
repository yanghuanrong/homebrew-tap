cask "dockbar" do
  version "0.2.0"
  sha256 "324b9e37f7200021dbb66cc80332a670fc9f4c9e892384d86c56d945349fdc9d"

  url "https://github.com/yanghuanrong/DockBar/releases/download/v#{version}/DockBar-#{version}.dmg"
  name "DockBar"
  desc "Touch Bar 上的 Dock"
  homepage "https://github.com/yanghuanrong/DockBar"

  depends_on macos: ">= :ventura"
  depends_on arch: :arm64

  app "DockBar.app"

  caveats <<~EOS
    DockBar 未签名未公证，首次打开请右键 -> 打开，
    或执行: sudo xattr -d com.apple.quarantine /Applications/DockBar.app
    并在「系统设置 → 隐私与安全性 → 辅助功能」勾选 DockBar。
  EOS
end

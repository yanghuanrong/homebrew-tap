cask "dockbar" do
  version "0.3.0"
  sha256 "d483c969abc0c34383731833022f5e915dc4dc4825937401bfad1931719e4e05"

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

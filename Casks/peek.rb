cask "peek" do
  version "0.1.0"
  sha256 "473eefc97ac0d2d4acb01992d4a4b94b7061d63f28eba3158ebbf08dd65b9b37"

  url "https://github.com/yanghuanrong/Peek/releases/download/v#{version}/Peek-#{version}.dmg"
  name "Peek"
  desc "macOS 划词翻译小工具"
  homepage "https://github.com/yanghuanrong/Peek"

  app "Peek.app"

  caveats <<~EOS
    Peek 未签名未公证，首次打开请右键 -> 打开，
    或执行: sudo xattr -d com.apple.quarantine /Applications/Peek.app
  EOS
end

cask "peek" do
  version "0.1.0"
  sha256 "036d1ce1e063d224eb163ff94ebd1899079c367ecb71e5e96bb88d1564c4bdf5"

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

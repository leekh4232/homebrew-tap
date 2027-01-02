cask "mallang-text2epub" do
  version "0.3.0"
  sha256 "ad663f73a21c1ef3c3550cc2c62d3ca90c0fcbd26396032a5aca524e66d306d5"

  url "https://github.com/leekh4232/mallang-text2epub/releases/download/v#{version}/mallang-text2epub-macos-arm64.zip"
  name "말랑말랑 Text2Epub"
  desc "Converts Markdown and text manuscripts to EPUB"
  homepage "https://hossam.kr/apps/mallang-text2epub/"

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "말랑말랑 Text2Epub.app"

  caveats <<~EOS
    Apple 개발자 서명이 없는 앱이라 처음 열 때 macOS가 막습니다.
    이 앱을 믿고 쓰려면 아래 명령을 한 번 실행하세요.
      xattr -dr com.apple.quarantine "#{appdir}/말랑말랑 Text2Epub.app"
  EOS
end

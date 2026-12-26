cask "hossam-text2epub" do
  version "0.2.8"
  sha256 "354c8001a9f3bbd53c95b39abf89c0d84d7da736a849126372d4e8d3717ef20a"

  url "https://github.com/leekh4232/hossam-text2epub/releases/download/v#{version}/Hossam-Text2Epub-macos-arm64.zip"
  name "Hossam Text2Epub"
  desc "Converts Markdown and text manuscripts to EPUB"
  homepage "https://hossam.kr/apps/hossam-text2epub/"

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Hossam Text2Epub.app"

  caveats <<~EOS
    Apple 개발자 서명이 없는 앱이라 처음 열 때 macOS가 막습니다.
    이 앱을 믿고 쓰려면 아래 명령을 한 번 실행하세요.
      xattr -dr com.apple.quarantine "#{appdir}/Hossam Text2Epub.app"
  EOS
end

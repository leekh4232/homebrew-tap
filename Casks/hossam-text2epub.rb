cask "hossam-text2epub" do
  version "0.2.0"
  sha256 "29cf6a17b76f8dc02a12c39f0159c1bb66e0aafcd0038d2256795ab73cf69c89"

  url "https://github.com/leekh4232/hossam-text2epub/releases/download/v#{version}/Hossam-Text2Epub-macos-arm64.zip",
      verified: "github.com/leekh4232/"
  name "Hossam Text2Epub"
  desc "Converts Markdown and text manuscripts to EPUB"
  homepage "https://txt2epub.hossam.kr/"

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

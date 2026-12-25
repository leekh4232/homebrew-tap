cask "hossam-idea-board" do
  version "0.0.6"
  sha256 "e6624c7ba0a5bba27f6a8be451bf1394dc629375fd977262c5a3bee96a4cff91"

  url "https://github.com/leekh4232/hossam-idea-board/releases/download/v#{version}/hossam-idea-board-macos-arm64.dmg",
      verified: "github.com/leekh4232/"
  name "Hossam Idea Board"
  desc "AI-assisted sticky note board and mind map"
  homepage "https://hib.hossam.kr/"

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Hossam Idea Board.app"

  caveats <<~EOS
    Apple 개발자 서명이 없는 앱이라 처음 열 때 macOS가 막습니다.
    이 앱을 믿고 쓰려면 아래 명령을 한 번 실행하세요.
      xattr -dr com.apple.quarantine "#{appdir}/Hossam Idea Board.app"
  EOS
end

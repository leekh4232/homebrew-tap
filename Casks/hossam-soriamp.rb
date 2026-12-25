cask "hossam-soriamp" do
  version "0.5.0"
  sha256 "c157639d68dc79d2ba889d20593188d9f8aaa671f79c2dd9082e3d298b837682"

  url "https://github.com/leekh4232/hossam-soriamp/releases/download/v#{version}/Hossam-SoriAmp-#{version}.zip",
      verified: "github.com/leekh4232/"
  name "Hossam SoriAmp"
  desc "Classic-style music player"
  homepage "https://soriamp.hossam.kr/"

  auto_updates true
  depends_on macos: :sonoma

  app "Hossam SoriAmp.app"

  caveats <<~EOS
    Apple 개발자 서명이 없는 앱이라 처음 열 때 macOS가 막습니다.
    이 앱을 믿고 쓰려면 아래 명령을 한 번 실행하세요.
      xattr -dr com.apple.quarantine "#{appdir}/Hossam SoriAmp.app"
  EOS
end

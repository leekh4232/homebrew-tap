cask "hossam-soriamp" do
  version "0.5.5"
  sha256 "ec4c601b9c8b22c09257df60745dcc48e49750dd9bd4132c06875b51da6caca5"

  url "https://github.com/leekh4232/hossam-soriamp/releases/download/v#{version}/Hossam-SoriAmp-#{version}.zip"
  name "Hossam SoriAmp"
  desc "Classic-style music player"
  homepage "https://hossam.kr/apps/hossam-soriamp/"

  auto_updates true
  depends_on macos: :sonoma

  app "Hossam SoriAmp.app"

  caveats <<~EOS
    Apple 개발자 서명이 없는 앱이라 처음 열 때 macOS가 막습니다.
    이 앱을 믿고 쓰려면 아래 명령을 한 번 실행하세요.
      xattr -dr com.apple.quarantine "#{appdir}/Hossam SoriAmp.app"
  EOS
end

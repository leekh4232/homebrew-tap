cask "hossam-soriamp" do
  version "0.5.6"
  sha256 "1db9e42867eb5a9cc61ef7b553c182fd1e8cb0844fe49f9e077f074c7e274f32"

  url "https://github.com/leekh4232/hossam-soriamp/releases/download/v#{version}/Hossam-SoriAmp-#{version}.zip"
  name "Hossam SoriAmp"
  desc "Classic-style music player"
  homepage "https://hossam.kr/apps/hossam-soriamp/"

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Hossam SoriAmp.app"

  caveats <<~EOS
    Apple 개발자 서명이 없는 앱이라 처음 열 때 macOS가 막습니다.
    이 앱을 믿고 쓰려면 아래 명령을 한 번 실행하세요.
      xattr -dr com.apple.quarantine "#{appdir}/Hossam SoriAmp.app"
  EOS
end

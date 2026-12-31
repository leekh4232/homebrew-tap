cask "mallang-soriamp" do
  version "0.6.0"
  sha256 "8e9f31aec7f33cb9e6c0649764cb42bbbd84a0aca29a8f27c2705190b6c3ae60"

  url "https://github.com/leekh4232/mallang-soriamp/releases/download/v#{version}/mallang-soriamp-#{version}.zip"
  name "말랑말랑 SoriAmp"
  desc "Classic-style music player"
  homepage "https://hossam.kr/apps/mallang-soriamp/"

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "말랑말랑 SoriAmp.app"

  caveats <<~EOS
    Apple 개발자 서명이 없는 앱이라 처음 열 때 macOS가 막습니다.
    이 앱을 믿고 쓰려면 아래 명령을 한 번 실행하세요.
      xattr -dr com.apple.quarantine "#{appdir}/말랑말랑 SoriAmp.app"
  EOS
end

cask "hossam-android-drive" do
  version "0.1.5"
  sha256 "3ca79778d8f7777a7439ae142f4b656f368f0415155982dc872160b641d8a079"

  url "https://github.com/leekh4232/hossam-android-drive/releases/download/v#{version}/Hossam-Android-Drive-#{version}.zip"
  name "Hossam Android Drive"
  desc "Shows Android device files in Finder over USB"
  homepage "https://hossam.kr/apps/hossam-android-drive/"

  depends_on cask: "android-platform-tools"
  depends_on macos: :ventura

  app "Hossam Android Drive.app"

  caveats <<~EOS
    Apple 개발자 서명이 없는 앱이라 처음 열 때 macOS가 막습니다.
    이 앱을 믿고 쓰려면 아래 명령을 한 번 실행하세요.
      xattr -dr com.apple.quarantine "#{appdir}/Hossam Android Drive.app"
  EOS
end

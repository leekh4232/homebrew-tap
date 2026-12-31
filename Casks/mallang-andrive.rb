cask "mallang-andrive" do
  version "0.2.0"
  sha256 "a0a980c9476522756e4856ba788495053880241749aa9b9a6b34b79cbb1df1f3"

  url "https://github.com/leekh4232/mallang-andrive/releases/download/v#{version}/Mallang-Andrive-#{version}.zip"
  name "말랑말랑 Andrive"
  desc "Shows Android device files in Finder over USB"
  homepage "https://hossam.kr/apps/mallang-andrive/"

  depends_on cask: "android-platform-tools"
  depends_on arch: :arm64
  depends_on macos: :ventura

  app "말랑말랑 Andrive.app"

  caveats <<~EOS
    Apple 개발자 서명이 없는 앱이라 처음 열 때 macOS가 막습니다.
    이 앱을 믿고 쓰려면 아래 명령을 한 번 실행하세요.
      xattr -dr com.apple.quarantine "#{appdir}/말랑말랑 Andrive.app"
  EOS
end

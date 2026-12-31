cask "mallang-site-manager" do
  version "0.12.6"
  sha256 "faf33a8d179c100b0da148481781ef0eb101d679ad516e6b78424e884b815044"

  url "https://github.com/leekh4232/mallang-site-manager/releases/download/v#{version}/mallang-site-manager-macos-arm64.zip"
  name "말랑말랑 Site Manager"
  desc "Runs and manages local development sites"
  homepage "https://hossam.kr/apps/mallang-site-manager/"

  auto_updates true
  depends_on arch: :arm64
  depends_on :macos

  app "mallang-site-manager.app"

  caveats <<~EOS
    Apple 개발자 서명이 없는 앱이라 처음 열 때 macOS가 막습니다.
    이 앱을 믿고 쓰려면 아래 명령을 한 번 실행하세요.
      xattr -dr com.apple.quarantine "#{appdir}/mallang-site-manager.app"
  EOS
end

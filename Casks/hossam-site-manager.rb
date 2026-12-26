cask "hossam-site-manager" do
  version "0.12.2"
  sha256 "4a5005e198e08db69646e7b42b23e727d9ebc9e796d66921b7625b6e81a12cf7"

  url "https://github.com/leekh4232/hossam-site-manager/releases/download/v#{version}/hossam-site-manager-macos-arm64.zip"
  name "Hossam Site Manager"
  desc "Runs and manages local development sites"
  homepage "https://hossam.kr/apps/hossam-site-manager/"

  auto_updates true
  depends_on arch: :arm64
  depends_on :macos

  app "Hossam Site Manager.app"

  caveats <<~EOS
    Apple 개발자 서명이 없는 앱이라 처음 열 때 macOS가 막습니다.
    이 앱을 믿고 쓰려면 아래 명령을 한 번 실행하세요.
      xattr -dr com.apple.quarantine "#{appdir}/Hossam Site Manager.app"
  EOS
end

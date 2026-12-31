cask "mallang-firewall" do
  version "0.2.0"
  sha256 "0c2fdae8c8740c85478d2d9b7fb5aadfdd08e0e755898954a55fe94b560fa653"

  url "https://github.com/leekh4232/mallang-firewall/releases/download/v#{version}/mallang-firewall-macos-arm64.zip"
  name "말랑말랑 방화벽"
  desc "Blocked port diagnosis and firewall manager"
  homepage "https://hossam.kr/apps/mallang-firewall/"

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "말랑말랑 방화벽.app"

  caveats <<~EOS
    Apple 개발자 서명이 없는 앱이라 처음 열 때 macOS가 막습니다.
    이 앱을 믿고 쓰려면 아래 명령을 한 번 실행하세요.
      xattr -dr com.apple.quarantine "#{appdir}/말랑말랑 방화벽.app"

    앱을 지워도 이 앱이 바꾼 방화벽 규칙은 남습니다.
    지우기 전에 앱의 「변경 기록」에서 되돌리세요.
  EOS
end

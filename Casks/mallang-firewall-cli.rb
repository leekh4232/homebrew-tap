cask "mallang-firewall-cli" do
  version "0.2.0"
  sha256 "19f3ce4bccbfa5309535db9441e082b75b2d6fa3e0df7279cc5dc16c60d2fb23"

  url "https://github.com/leekh4232/mallang-firewall/releases/download/v#{version}/mallang-firewall-cli-macos-arm64.zip"
  name "말랑말랑 방화벽 명령"
  desc "Command-line tool for blocked port diagnosis and firewall management"
  homepage "https://hossam.kr/apps/mallang-firewall/"

  depends_on arch: :arm64
  depends_on macos: :ventura

  binary "mallang-firewall"
  binary "mallang-firewall", target: "hossam-firewall"

  caveats <<~EOS
    Apple 개발자 서명이 없는 명령이라 처음 실행할 때 macOS가 막습니다.
    이 명령을 믿고 쓰려면 아래 명령을 한 번 실행하세요. 새 버전으로 올린 뒤에도 한 번 필요합니다.
      xattr -d com.apple.quarantine "#{HOMEBREW_PREFIX}/bin/mallang-firewall"

    이 명령을 지워도 바꾼 방화벽 규칙은 남습니다.
    지우기 전에 mallang-firewall history로 번호를 찾아 mallang-firewall undo 번호로 되돌리세요.
  EOS
end

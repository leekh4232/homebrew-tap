cask "hossam-firewall-cli" do
  arch arm: "arm64", intel: "x64"

  version "0.1.5"
  sha256 arm:   "06cda2a2c064c8ee14819cf73bd00155071645a2c23564fae73898b058614767",
         intel: "0c5372e681c99ffed37613b6fcd6a508ad5b2e451253242066af46bdd235d0a4"

  url "https://github.com/leekh4232/hossam-firewall/releases/download/v#{version}/hossam-firewall-cli-macos-#{arch}.zip"
  name "Hossam Firewall CLI"
  desc "Command-line tool for blocked port diagnosis and firewall management"
  homepage "https://hossam.kr/apps/hossam-firewall/"

  depends_on macos: :ventura

  binary "hossam-firewall"

  caveats <<~EOS
    Apple 개발자 서명이 없는 명령이라 처음 실행할 때 macOS가 막습니다.
    이 명령을 믿고 쓰려면 아래 명령을 한 번 실행하세요. 새 버전으로 올린 뒤에도 한 번 필요합니다.
      xattr -d com.apple.quarantine "#{HOMEBREW_PREFIX}/bin/hossam-firewall"

    이 명령을 지워도 바꾼 방화벽 규칙은 남습니다.
    지우기 전에 hossam-firewall history로 번호를 찾아 hossam-firewall undo 번호로 되돌리세요.
  EOS
end

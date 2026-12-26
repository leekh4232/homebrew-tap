cask "hossam-firewall" do
  arch arm: "arm64", intel: "x64"

  version "0.1.4"
  sha256 arm:   "7641ea11c541cc3dc37209011af9a7fcded10f6c7413b6ec8afd9ff6b5840a45",
         intel: "c4d79efdc6cb22550f98b2ab4a4965493069c6e0fec13dc06639411229379ec1"

  url "https://github.com/leekh4232/hossam-firewall/releases/download/v#{version}/hossam-firewall-macos-#{arch}.zip"
  name "Hossam Firewall"
  desc "Blocked port diagnosis and firewall manager"
  homepage "https://hossam.kr/apps/hossam-firewall/"

  depends_on macos: :ventura

  app "Hossam Firewall.app"

  caveats <<~EOS
    Apple 개발자 서명이 없는 앱이라 처음 열 때 macOS가 막습니다.
    이 앱을 믿고 쓰려면 아래 명령을 한 번 실행하세요.
      xattr -dr com.apple.quarantine "#{appdir}/Hossam Firewall.app"

    앱을 지워도 이 앱이 바꾼 방화벽 규칙은 남습니다.
    지우기 전에 앱의 「변경 기록」에서 되돌리세요.
  EOS
end

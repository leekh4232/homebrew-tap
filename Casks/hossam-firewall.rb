cask "hossam-firewall" do
  arch arm: "arm64", intel: "x64"

  version "0.1.3"
  sha256 arm:   "21d33b6917e04f942838950aac25e77dba0291eb585e193e88690d33385ead37",
         intel: "9ef33955f526a9fe69d9f100922be27cf40ab9e818d803242644e56da90c9912"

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
  EOS
end

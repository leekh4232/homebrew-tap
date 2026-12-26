cask "hossam-firewall" do
  arch arm: "arm64", intel: "x64"

  version "0.1.2"
  sha256 arm:   "17b51f8bbdf170505e995f871acaab740a025f4749d466193152987b38fe80d5",
         intel: "530c2ce15143ee994bea723fffb81f9edc213a281901391925115e7f1cfcfa50"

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

cask "hossam-firewall" do
  arch arm: "arm64", intel: "x64"

  version "0.1.1"
  sha256 arm:   "aa47e070fc6578222d69510283eee2011dd5e283dea4c11024a85cafa8808893",
         intel: "d60bc9024e419da68a49c2404078048ddef4474b0fccbbf4a140a1a2bf9c7f38"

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

cask "hossam-firewall" do
  arch arm: "arm64", intel: "x64"

  version "0.1.0"
  sha256 arm:   "d79bf10ab72b1f1b4c576b0c6aa7e59fb28732ad05545cae1fa9bedd3837fb26",
         intel: "51d8f7f98035fbdd84decbe0771bcea83db3dc9b23ced6b3b5bbe4a3a757f301"

  url "https://github.com/leekh4232/hossam-firewall/releases/download/v#{version}/hossam-firewall-macos-#{arch}.zip",
      verified: "github.com/leekh4232/"
  name "Hossam Firewall"
  desc "Blocked port diagnosis and firewall manager"
  homepage "https://hfw.hossam.kr/"

  depends_on macos: :ventura

  app "Hossam Firewall.app"

  caveats <<~EOS
    Apple 개발자 서명이 없는 앱이라 처음 열 때 macOS가 막습니다.
    이 앱을 믿고 쓰려면 아래 명령을 한 번 실행하세요.
      xattr -dr com.apple.quarantine "#{appdir}/Hossam Firewall.app"
  EOS
end

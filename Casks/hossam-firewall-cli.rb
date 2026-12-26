cask "hossam-firewall-cli" do
  arch arm: "arm64", intel: "x64"

  version "0.1.3"
  sha256 arm:   "6041087f90963b6e1ca3d437d39de1f254faf51fe2fcbc58b1ba0344aff07fa7",
         intel: "f2a6ba8db8e563f05b24eed920039dfd78a55755c3123c597c8b9d068ce691d7"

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
  EOS
end

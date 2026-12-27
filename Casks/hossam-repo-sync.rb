cask "hossam-repo-sync" do
  version "0.26.1"
  sha256 "ce22703a3376b359db66758f016e0c051c191679b48600fe393032d854005ee2"

  url "https://github.com/leekh4232/hossam-repo-sync/releases/download/v#{version}/hossam-repo-sync-macos-arm64.zip"
  name "Hossam Repo Sync"
  desc "Git repository manager and synchroniser"
  homepage "https://hossam.kr/apps/hossam-repo-sync/"

  auto_updates true
  depends_on arch: :arm64
  depends_on :macos

  app "hossam-repo-sync.app", target: "Hossam Repo Sync.app"

  caveats <<~EOS
    Apple 개발자 서명이 없는 앱이라 처음 열 때 macOS가 막습니다.
    이 앱을 믿고 쓰려면 아래 명령을 한 번 실행하세요.
      xattr -dr com.apple.quarantine "#{appdir}/Hossam Repo Sync.app"
  EOS
end

cask "hossam-repo-sync" do
  version "0.25.4"
  sha256 "2f709ed65ed61c3902a059fdd691deb35ab9b38e999fb5ddb9dc2aa96cf95154"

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

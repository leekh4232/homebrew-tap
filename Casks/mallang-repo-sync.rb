cask "mallang-repo-sync" do
  version "0.26.4"
  sha256 "d45e027347f4bf7e2b04e050e99c65cc2086e0dbdbec5ba2a70937fdbe0cf55f"

  url "https://github.com/leekh4232/mallang-repo-sync/releases/download/v#{version}/mallang-repo-sync-macos-arm64.zip"
  name "말랑말랑 Repo Sync"
  desc "Git repository manager and synchroniser"
  homepage "https://hossam.kr/apps/mallang-repo-sync/"

  auto_updates true
  depends_on arch: :arm64
  depends_on :macos

  app "mallang-repo-sync.app"

  caveats <<~EOS
    Apple 개발자 서명이 없는 앱이라 처음 열 때 macOS가 막습니다.
    이 앱을 믿고 쓰려면 아래 명령을 한 번 실행하세요.
      xattr -dr com.apple.quarantine "#{appdir}/mallang-repo-sync.app"
  EOS
end

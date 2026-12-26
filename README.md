# Hossam Homebrew Tap

Hossam 시리즈 앱을 [Homebrew](https://brew.sh/)로 설치하는 저장소임

## 설치

```sh
brew install --cask leekh4232/tap/hossam-repo-sync
```

마지막 이름만 아래 표의 이름으로 바꾸면 됨

| 앱 | 하는 일 | 설치 이름 | 필요한 맥 |
| --- | --- | --- | --- |
| [Hossam Repo Sync](https://hossam.kr/apps/hossam-repo-sync/) | Git 저장소 여러 개를 한 창에서 동기화 | `hossam-repo-sync` | Apple Silicon |
| [Hossam Site Manager](https://hossam.kr/apps/hossam-site-manager/) | 로컬 개발 사이트 실행과 관리 | `hossam-site-manager` | Apple Silicon |
| [Hossam SoriAmp](https://hossam.kr/apps/hossam-soriamp/) | 클래식 스타일 음악 플레이어 | `hossam-soriamp` | Apple Silicon·Intel, macOS 14 이상 |
| [Hossam Firewall](https://hossam.kr/apps/hossam-firewall/) | 막힌 포트의 원인 찾기와 방화벽 관리 | `hossam-firewall` | Apple Silicon·Intel, macOS 13 이상 |
| [Hossam Text2Epub](https://hossam.kr/apps/hossam-text2epub/) | Markdown·TXT 원고를 EPUB 전자책으로 변환 | `hossam-text2epub` | Apple Silicon, macOS 14.4 이상 |
| [Hossam Idea Board](https://hossam.kr/apps/hossam-idea-board/) | AI와 함께 생각을 정리하는 포스트잇 보드와 마인드맵 | `hossam-idea-board` | Apple Silicon, macOS 13 이상 |

## 처음 열기

Apple 개발자 서명이 없는 앱이라 처음 열 때 macOS가 막음. 이 앱을 믿고 쓰려면 설치가 끝난 뒤 터미널에 나오는 명령을 한 번 실행함. 이 명령은 macOS의 확인 절차를 건너뛰게 하므로 이 저장소로 받은 앱에만 써야 함

```sh
xattr -dr com.apple.quarantine "/Applications/Hossam Repo Sync.app"
```

## 이미 설치한 앱

같은 이름의 앱이 응용 프로그램 폴더에 있으면 설치가 멈춤. 있던 앱을 휴지통으로 옮긴 뒤 다시 설치함

## 업데이트와 삭제

Hossam Firewall은 `brew upgrade --cask hossam-firewall`로, 나머지 앱은 앱 안의 자동 업데이트로 새 버전을 받음. 삭제는 아래 명령으로 함

```sh
brew uninstall --cask hossam-repo-sync
```

## 새 버전 반영

GitHub Actions가 하루 한 번(한국 시각 05:41 무렵) 앱마다 최신 릴리스를 보고 `Casks/`의 `version`과 `sha256`을 고쳐 push함. 바로 반영하려면 Actions 화면에서 「앱 버전 갱신」을 실행함

- 릴리스 태그는 `v0.1.0` 형식이어야 하고, 릴리스 파일의 이름이 바뀌면 `Casks/<설치 이름>.rb`의 `url`을 직접 고쳐야 함
- 저장소에 60일 동안 활동이 없으면 GitHub이 예약 실행을 끔. Actions 화면에서 다시 켤 수 있음

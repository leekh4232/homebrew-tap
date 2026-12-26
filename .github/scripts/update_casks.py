"""Casks/의 앱마다 GitHub의 최신 릴리스를 보고 version과 sha256을 고친다.

한 앱이라도 읽지 못하거나 릴리스 파일이 없으면 그 앱은 그대로 두고, 나머지를 고친 뒤 실패로 끝난다.
"""

import json
import re
import subprocess
import sys
from pathlib import Path

CASKS = Path(__file__).resolve().parents[2] / "Casks"
URL = re.compile(r'url "https://github\.com/([^/]+/[^/]+)/releases/download/v#\{version\}/([^"]+)"')
VERSION = re.compile(r'(?<=version ")[^"]+')
# sha256 "..." 하나이거나, sha256 arm: "...", intel: "..." 두 개이다.
DIGEST = re.compile(r'(?:(arm|intel): +)?"([0-9a-f]{64})"')


def latest(repo):
    command = ["gh", "api", f"repos/{repo}/releases/latest"]
    release = json.loads(subprocess.run(command, check=True, capture_output=True, text=True).stdout)
    version = release["tag_name"].removeprefix("v")
    if not re.fullmatch(r"\d+(\.\d+)+", version):
        raise ValueError(f"버전 형식이 이상함: {version}")
    return version, {asset["name"]: asset["digest"] for asset in release["assets"]}


def update(path):
    text = path.read_text(encoding="utf-8")
    repo, filename = URL.search(text).groups()
    version, digests = latest(repo)
    if version == VERSION.search(text)[0]:
        return
    # sha256 줄에도 arm:과 intel:이 있으므로 arch 줄에서만 읽는다
    arch_line = re.search(r"^ *arch .*$", text, re.M)
    arches = dict(re.findall(r'(arm|intel): "(\w+)"', arch_line[0])) if arch_line else {}

    def digest(match):
        name = filename.replace("#{version}", version).replace("#{arch}", arches.get(match[1], ""))
        value = digests[name].removeprefix("sha256:")
        if not re.fullmatch(r"[0-9a-f]{64}", value):
            raise ValueError(f"SHA-256 형식이 이상함: {name}")
        return match[0].replace(match[2], value)

    text = VERSION.sub(version, DIGEST.sub(digest, text), count=1)
    path.write_text(text, encoding="utf-8")
    print(f"{path.stem} {version}")


failed = False
for cask in sorted(CASKS.glob("*.rb")):
    try:
        update(cask)
    except Exception as error:
        failed = True
        print(f"::error::{cask.stem}: {error!r}")
sys.exit(failed)

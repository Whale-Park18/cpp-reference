#!/usr/bin/env bash
# Ubuntu universe 저장소를 통해 ninja-build를 설치한다.
# CMakePresets.json의 "default" 프리셋이 generator로 Ninja를 사용하므로,
# 이 저장소를 빌드하려면 ninja가 필요하다.
set -euo pipefail

if [[ $EUID -eq 0 ]]; then
  SUDO=""
else
  SUDO="sudo"
fi

echo "==> apt 패키지 목록 갱신"
$SUDO apt-get update

echo "==> ninja-build 설치"
$SUDO apt-get install -y ninja-build

echo "==> 설치 확인"
ninja --version

cat <<EOF

완료. Ninja가 설치되었습니다.

CMakePresets.json의 "default" 프리셋이 이 Ninja를 generator로 사용합니다.
EOF

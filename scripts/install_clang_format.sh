#!/usr/bin/env bash
# Ubuntu universe 저장소를 통해 clang-format을 설치한다. 별도 PPA는 필요 없으며,
# Ubuntu가 현재 배포 중인 버전(noble 기준 18.x)이 그대로 설치된다.
# 설치된 clang-format은 scripts/format.sh에서 이 저장소의 소스 파일들을 포맷할 때 사용한다.
set -euo pipefail

# 이미 root이면(컨테이너/CI 환경 등) sudo 없이 실행하고, 아니면 sudo를 붙인다.
if [[ $EUID -eq 0 ]]; then
  SUDO=""
else
  SUDO="sudo"
fi

echo "==> apt 패키지 목록 갱신"
$SUDO apt-get update

echo "==> clang-format 설치"
$SUDO apt-get install -y clang-format

echo "==> 설치 확인"
clang-format --version

cat <<EOF

완료. clang-format이 설치되었습니다.

scripts/format.sh를 실행하면 이 저장소의 모든 소스 파일을 포맷합니다.
EOF

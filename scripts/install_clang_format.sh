#!/usr/bin/env bash
# Ubuntu universe 저장소를 통해 clang-format-20을 설치한다. 별도 PPA는 필요 없으며,
# noble-updates/universe에 이미 20.x가 올라와 있다.
# .clang-format이 사용하는 일부 옵션(AlignFunctionDeclarations, BreakTemplateDeclarations 등)은
# Ubuntu noble 기본 패키지인 clang-format 18.x에서는 지원되지 않아 20 이상이 필요하다.
# 설치된 clang-format-20은 scripts/format.sh에서 이 저장소의 소스 파일들을 포맷할 때 사용한다.
set -euo pipefail

# 이미 root이면(컨테이너/CI 환경 등) sudo 없이 실행하고, 아니면 sudo를 붙인다.
if [[ $EUID -eq 0 ]]; then
  SUDO=""
else
  SUDO="sudo"
fi

echo "==> apt 패키지 목록 갱신"
$SUDO apt-get update

echo "==> clang-format-20 설치"
$SUDO apt-get install -y clang-format-20

echo "==> 설치 확인"
clang-format-20 --version

cat <<EOF

완료. clang-format-20이 설치되었습니다.

scripts/format.sh를 실행하면 이 저장소의 모든 소스 파일을 포맷합니다.
EOF

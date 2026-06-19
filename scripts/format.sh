#!/usr/bin/env bash
# 이 저장소(cpp11~cpp26)의 모든 .cpp/.h/.hpp 파일에 clang-format을 적용한다.
# build/, .git/ 디렉터리는 검사 대상에서 제외한다.
# --style=file은 각 파일 기준으로 가장 가까운 .clang-format을 찾아 적용하며,
# 없으면 LLVM 기본 스타일로 폴백한다(설치 후 scripts/install_clang_format.sh 참고).
set -euo pipefail

if ! command -v clang-format >/dev/null 2>&1; then
  echo "clang-format이 설치되어 있지 않습니다. 'sudo apt-get install clang-format'으로 설치하세요." >&2
  exit 1
fi

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

find "$ROOT_DIR" \( -path "$ROOT_DIR/build" -o -path "*/.git" \) -prune -o \
  -type f \( -name "*.cpp" -o -name "*.h" -o -name "*.hpp" \) -print0 |
  xargs -0 clang-format -i --style=file

echo "포맷 적용 완료."

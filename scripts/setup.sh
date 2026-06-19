#!/usr/bin/env bash
# 이 저장소를 빌드/포맷하는 데 필요한 도구를 한 번에 설치한다.
# ninja -> clang-format -> gcc(이 프로젝트가 목표로 하는 C++ 표준용) 순으로 진행하며,
# 각 단계는 scripts/install_*.sh에 위임한다.
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo "=== [1/3] Ninja 설치 ==="
"$SCRIPT_DIR/install_ninja.sh"

echo "=== [2/3] clang-format 설치 ==="
"$SCRIPT_DIR/install_clang_format.sh"

echo "=== [3/3] GCC 설치 ==="
"$SCRIPT_DIR/install_gcc.sh"

cat <<EOF

모든 설치가 완료되었습니다.

cmake --preset default 로 이 저장소를 구성할 수 있습니다.
EOF

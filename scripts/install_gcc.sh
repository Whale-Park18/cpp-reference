#!/usr/bin/env bash
# ppa:ubuntu-toolchain-r/test를 통해 이 프로젝트가 목표로 하는 최신 C++ 표준에 필요한
# GCC 버전을 배포판 기본 GCC와 함께 설치한다. 기본 gcc/g++ alternative는 건드리지
# 않으므로, 이 버전으로 빌드하려면 아래 GCC_VERSION에 해당하는 gcc-N/g++-N을
# 명시적으로 지정해야 한다(예: CMAKE_CXX_COMPILER).
#
# 아래 GCC_VERSION은 새 C++ 표준이 나와 더 높은 버전이 필요해질 때마다 갱신한다.
# 현재 어떤 표준 때문에 이 버전을 쓰는지는 README.md의 "개발 환경 설치" 절을 참고.
set -euo pipefail

GCC_VERSION=16
PRIORITY=10 # 배포판 기본 gcc alternative보다 낮은 우선순위를 줘서 기본값이 되지 않게 한다

if [[ $EUID -eq 0 ]]; then
  SUDO=""
else
  SUDO="sudo"
fi

echo "==> ppa:ubuntu-toolchain-r/test 추가"
$SUDO add-apt-repository -y ppa:ubuntu-toolchain-r/test
$SUDO apt-get update

echo "==> g++-${GCC_VERSION} 설치 (gcc-${GCC_VERSION}는 의존성으로 함께 설치됨)"
$SUDO apt-get install -y "g++-${GCC_VERSION}"

echo "==> update-alternatives 등록 (기본값으로 설정되지 않도록 우선순위 ${PRIORITY} 유지)"
$SUDO update-alternatives --install /usr/bin/gcc gcc "/usr/bin/gcc-${GCC_VERSION}" "${PRIORITY}" \
  --slave /usr/bin/g++ g++ "/usr/bin/g++-${GCC_VERSION}"

echo "==> 설치 확인"
"/usr/bin/gcc-${GCC_VERSION}" --version
"/usr/bin/g++-${GCC_VERSION}" --version

cat <<EOF

완료. gcc-${GCC_VERSION}/g++-${GCC_VERSION}가 기존 기본 컴파일러
(현재 $(gcc --version | head -n1))와 함께 설치되었습니다.

이 프로젝트를 GCC ${GCC_VERSION}로 빌드하려면 다음과 같이 명시적으로 지정하세요:
  cmake --preset <preset> -DCMAKE_C_COMPILER=gcc-${GCC_VERSION} -DCMAKE_CXX_COMPILER=g++-${GCC_VERSION}
EOF

# cpp-reference

C++11 ~ C++26 버전별 기능을 정리하는 개인 레퍼런스 저장소.

**[요구 사항]**
- CMake 3.25 이상
- g++-15 (`./setup.sh` 스크립트 실행으로 설치, cpp26 빌드에 필요)

**[빌드 구성]**
- cpp11, cpp14, cpp17, cpp20, cpp23, cpp26 디렉터리별로 해당 표준(`-std=c++XX`)으로 빌드
- 각 디렉터리의 `src/*.cpp` 파일마다 실행 파일 생성 (예: `cpp23_foo`)
- 공통 헤더는 `common/` 디렉터리에서 include

**[빌드 방법]**
```bash
./setup.sh            # g++-15 설치 (최초 1회)
cmake -S . -B build
cmake --build build
```

**[새 예제 추가]**
- 해당 표준 디렉터리의 `src/` 아래에 `.cpp` 파일을 추가하면 자동으로 빌드 대상에 포함됨
- 예

```
cpp-reference/
├── build/
│   ├── cpp11/
│   │   └── cpp11_unique_ptr (응용 프로그램)
│   ├── cpp14/
│   ├── cpp17/
│   ├── cpp20/
│   ├── cpp23/
│   └── cpp26/
├── common/
├── cpp11
│   ├── CMakeLists.txt
│   └── src/
│       └── unique_ptr.cpp (예제 파일)
├── cpp14/ 
├── cpp17/ 
├── cpp20/ 
├── cpp23/ 
├── cpp26/ 
└── CMakeLists.txt
```
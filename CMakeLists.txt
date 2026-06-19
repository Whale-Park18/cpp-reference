cmake_minimum_required(VERSION 3.25)

# cpp26/ requires a compiler with broad -std=c++26 support (GCC 16+).
# Use g++-16 if available (see scripts/install_gcc.sh), otherwise fall back to the default.
find_program(GXX16 g++-16)
if(GXX16)
    set(CMAKE_CXX_COMPILER ${GXX16})
endif()

project(cpp-reference)

add_subdirectory(cpp11)
add_subdirectory(cpp14)
add_subdirectory(cpp17)
add_subdirectory(cpp20)
add_subdirectory(cpp23)
add_subdirectory(cpp26)
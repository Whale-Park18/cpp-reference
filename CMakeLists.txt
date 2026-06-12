cmake_minimum_required(VERSION 3.25)

# cpp26/ requires a compiler with -std=gnu++26 support (GCC 14+).
# Use g++-15 if available (see setup.sh), otherwise fall back to the default.
find_program(GXX15 g++-15)
if(GXX15)
    set(CMAKE_CXX_COMPILER ${GXX15})
endif()

project(cpp-reference)

add_subdirectory(cpp11)
add_subdirectory(cpp14)
add_subdirectory(cpp17)
add_subdirectory(cpp20)
add_subdirectory(cpp23)
add_subdirectory(cpp26)
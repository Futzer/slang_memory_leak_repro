# NOTE: 3.31.6 is the version used by Visual Studio 2022 Community.
cmake_minimum_required(VERSION 3.31.6...4.3 FATAL_ERROR)

project(SlangLeakRepro)

set(CMAKE_CXX_STANDARD 23)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

add_executable(${PROJECT_NAME})
add_subdirectory(source)

# Statically link to Slang.
set(SLANG_LIB_TYPE STATIC CACHE STRING "")
add_subdirectory(external/slang)
target_link_libraries(${PROJECT_NAME} PRIVATE slang)

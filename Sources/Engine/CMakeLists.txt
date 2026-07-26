cmake_minimum_required(VERSION 3.20)

set(CMAKE_CXX_STANDARD 17)

add_engine_library(AquaEngine SHARED
    lib.cpp
)

target_compile_definitions(AquaEngine PRIVATE ENGINE_BUILD_SHARED_LIBRARY)
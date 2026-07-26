cmake_minimum_required(VERSION 3.20)

set(CMAKE_CXX_STANDARD 17)

project(AquaEngine)

include(CMake/Utils.cmake)

set(AQUA_BINARY_DIRECTORY ${CMAKE_BINARY_DIR}/Engine/Binaries)
# set(AQUA_INTERMEDIATE_DIRECTORY ${CMAKE_SOURCE_DIR}/Engine/Intermeidates)

set(CMAKE_RUNTIME_OUTPUT_DIRECTORY ${AQUA_BINARY_DIRECTORY})
set(CMAKE_LIBRARY_OUTPUT_DIRECTORY ${AQUA_BINARY_DIRECTORY})
set(CMAKE_ARCHIVE_OUTPUT_DIRECTORY ${AQUA_BINARY_DIRECTORY}/Libraries)

include_directories(
    # Engine headers
    Sources/Core/Headers

    # Third-Party headers
    Third-Party/spdlog/include
)

# Build third-party dependencies
add_subdirectory(Third-Party/spdlog)

# Build Engine
add_subdirectory(Sources/Engine)

# Build Editor
add_subdirectory(Sources/Editor)

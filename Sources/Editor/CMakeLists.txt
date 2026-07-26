cmake_minimum_required(VERSION 3.20)

add_executable(AquaEditor
    main.cpp
)

target_link_libraries(AquaEditor PRIVATE
    AquaEngine
)
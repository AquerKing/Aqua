function(add_engine_library name type)

    add_library(${name} ${type} ${ARGN})

    if (WIN32 AND "${type}" STREQUAL "SHARED")
        set_target_properties(${name} PROPERTIES
            RUNTIME_OUTPUT_DIRECTORY ${AQUA_BINARY_DIRECTORY}
        )
    endif()

    if (NOT MSVC)
        target_compile_options(${name} PRIVATE -fvisibility=hidden)
    endif()

endfunction(add_engine_library name type sources)

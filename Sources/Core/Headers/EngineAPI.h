#pragma once

#if defined(_WIN32) || defined(_WIN64)
#ifdef ENGINE_BUILD_SHARED_LIBRARY
#define ENGINE_API __declspec(dllexport)
#else
#define ENGINE_API __declspec(dllimport)
#endif
#else
#ifdef ENGINE_BUILD_SHARED_LIBRARY
#define ENGINE_API __attribute__((visibility("default")))
#else
#define ENGINE_API
#endif
#endif
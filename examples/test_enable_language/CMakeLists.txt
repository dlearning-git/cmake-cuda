cmake_minimum_required(VERSION 3.25)

project(test_enable_language)

if(NOT DEFINED CMAKE_MODULE_PATH)
    message(FATAL_ERROR "define CMAKE_MODULE_PATH to path of this repo")
endif()

set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CUDA_STANDARD 17)

set(CMAKE_CUDA_ARCHITECTURES dlgput64)
set(CMAKE_CUDA_FLAGS "-DXXX -DYYY")

include(CheckLanguage)
check_language(CUDA)

message("CMAKE_CUDA_COMPILER = ${CMAKE_CUDA_COMPILER}")

if (CMAKE_CUDA_COMPILER)
  enable_language(CUDA)
endif()

message("CMAKE_CUDA_COMPILER_VERSION = ${CMAKE_CUDA_COMPILER_VERSION}")
message("CMAKE_CUDA_COMPILER_TOOLKIT_VERSION = ${CMAKE_CUDA_COMPILER_TOOLKIT_VERSION}")

add_executable(language_test main.cu)

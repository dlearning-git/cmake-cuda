cmake_minimum_required(VERSION 3.25)

project(test_find_cuda_toolkit)

if(NOT DEFINED CMAKE_MODULE_PATH)
    message(FATAL_ERROR "define CMAKE_MODULE_PATH to path of this repo")
endif()

find_package(CUDAToolkit REQUIRED)

message("CUDAToolkit_BIN_DIR = ${CUDAToolkit_BIN_DIR}")
message("CUDAToolkit_INCLUDE_DIRS = ${CUDAToolkit_INCLUDE_DIRS}")
message("CUDAToolkit_LIBRARY_DIR = ${CUDAToolkit_LIBRARY_DIR}")
message("CUDAToolkit_LIBRARY_ROOT = ${CUDAToolkit_LIBRARY_ROOT}")
message("CUDAToolkit_TARGET_DIR = ${CUDAToolkit_TARGET_DIR}")
message("CUDAToolkit_NVCC_EXECUTABLE = ${CUDAToolkit_NVCC_EXECUTABLE}")

# CMAKE_CUDA_COMPILER_VERSION and CMAKE_CUDA_COMPILER_TOOLKIT_VERSION is defined by enable_language(CUDA)
message("CMAKE_CUDA_COMPILER_VERSION = ${CMAKE_CUDA_COMPILER_VERSION}")
message("CMAKE_CUDA_COMPILER_TOOLKIT_VERSION = ${CMAKE_CUDA_COMPILER_TOOLKIT_VERSION}")
message("CUDAToolkit_VERSION = ${CUDAToolkit_VERSION}")

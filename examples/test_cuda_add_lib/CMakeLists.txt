cmake_minimum_required(VERSION 3.25)

project(cuda_add_lib)

if(NOT DEFINED CMAKE_MODULE_PATH)
    message(FATAL_ERROR "define CMAKE_MODULE_PATH to path of this repo")
endif()

set(CUDA_NVCC_FLAGS "--cuda-gpu-arch=dlgput64")
find_package(CUDA REQUIRED)

set(CUDA_SEPARABLE_COMPILATION ON)

add_subdirectory(Math)
add_subdirectory(Hello)

add_executable(main main.cpp)

target_link_libraries(main PRIVATE math hello)

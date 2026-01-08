cmake_minimum_required(VERSION 3.25)

project(cuda_add_exe)

if(NOT DEFINED CMAKE_MODULE_PATH)
    message(FATAL_ERROR "define CMAKE_MODULE_PATH to path of this repo")
endif()

set(CUDA_NVCC_FLAGS "--cuda-gpu-arch=dlgput64")
find_package(CUDA REQUIRED)

cuda_add_executable(cublas cublas.cu)
target_link_libraries(cublas ${CUDA_CUBLAS_LIBRARIES})

cuda_add_executable(timer timer.cu)

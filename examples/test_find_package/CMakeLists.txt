cmake_minimum_required(VERSION 3.25)

project(test_find_package)

if(NOT DEFINED CMAKE_MODULE_PATH)
    message(FATAL_ERROR "define CMAKE_MODULE_PATH to path of this repo")
endif()

set(CMAKE_CXX_STANDARD 17)
set(CMAKE_BUILD_TYPE Debug)
set(CMAKE_CXX_FLAGS "-DHELLO_CXX1 -DHELLO_CXX2")

set(CUDA_NVCC_FLAGS "--cuda-gpu-arch=dlgput64 -DHELLO_FLAGS")
find_package(CUDA REQUIRED)

cuda_add_executable(cuda_add_executable_hello hello.cu
    OPTIONS -DHELLO_CUDA1 -DHELLO_CUDA2
            DEBUG -DHELLO_CUDA_DEBUG1 -DHELLO_CUDA_DEBUG2
            RELEASE -DHELLO_CUDA_RELEASE1 -DHELLO_CUDA_RELEASE2)

cuda_compile(cuda_compile_hello hello.cu
    OPTIONS -DHELLO_CUDA1 -DHELLO_CUDA2
            DEBUG -DHELLO_CUDA_DEBUG1 -DHELLO_CUDA_DEBUG2
            RELEASE -DHELLO_CUDA_RELEASE1 -DHELLO_CUDA_RELEASE2)

cuda_compile_ptx(cuda_compile_ptx_hello hello.cu
    OPTIONS -DHELLO_CUDA1 -DHELLO_CUDA2
            DEBUG -DHELLO_CUDA_DEBUG1 -DHELLO_CUDA_DEBUG2
            RELEASE -DHELLO_CUDA_RELEASE1 -DHELLO_CUDA_RELEASE2)

cuda_compile_cubin(cuda_compile_cubin_hello hello.cu
    OPTIONS -DHELLO_CUDA1 -DHELLO_CUDA2
            DEBUG -DHELLO_CUDA_DEBUG1 -DHELLO_CUDA_DEBUG2
            RELEASE -DHELLO_CUDA_RELEASE1 -DHELLO_CUDA_RELEASE2)

cuda_compile_fatbin(cuda_compile_fatbin_hello hello.cu
    OPTIONS -DHELLO_CUDA1 -DHELLO_CUDA2
            DEBUG -DHELLO_CUDA_DEBUG1 -DHELLO_CUDA_DEBUG2
            RELEASE -DHELLO_CUDA_RELEASE1 -DHELLO_CUDA_RELEASE2)

add_custom_target(cuda_file ALL
        DEPENDS ${cuda_compile_hello} ${cuda_compile_ptx_hello}
                ${cuda_compile_cubin_hello} ${cuda_compile_fatbin_hello}
                hello.cu
        SOURCES hello.cu)

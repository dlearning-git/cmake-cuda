cmake_minimum_required(VERSION 3.25)

project(test_enable_language_rdc)

if(NOT DEFINED CMAKE_MODULE_PATH)
    message(FATAL_ERROR "define CMAKE_MODULE_PATH to path of this repo")
endif()

set(CMAKE_CUDA_FLAGS "--save-temps")
set(CMAKE_CUDA_ARCHITECTURES dlgput64 dlgpux64)

enable_language(CUDA)

add_executable(language_rdc_test main.cu hello.cu)

set_target_properties(language_rdc_test PROPERTIES CUDA_SEPARABLE_COMPILATION ON)

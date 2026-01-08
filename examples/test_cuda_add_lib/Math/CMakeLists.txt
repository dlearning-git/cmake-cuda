cuda_add_library(math math.cu math_impl.cu)

target_include_directories(math INTERFACE .)

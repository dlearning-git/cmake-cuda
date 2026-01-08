#!/usr/bin/env bash

CUR_DIR="$(dirname "$(readlink -f "$0")")"
REPO_DIR="$(dirname "$CUR_DIR")"
echo "path of cmake-cuda: $REPO_DIR"

cmake_and_build() {
    cd "$1" || ( echo "$1 not exists" && exit 1 )

    if [ -d build ]; then
        rm -rf build
    fi
    cmake -B build -DCMAKE_MODULE_PATH="$REPO_DIR"
    cmake --build build
    cd ..
}

cmake_and_build test_cuda_add_exe
cmake_and_build test_cuda_add_lib
cmake_and_build test_enable_language
cmake_and_build test_enable_language_rdc
cmake_and_build test_find_cuda_toolkit
cmake_and_build test_find_package

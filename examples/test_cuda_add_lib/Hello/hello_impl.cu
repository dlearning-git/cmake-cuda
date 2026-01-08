#include <cstdio>

template<int N>
__global__ void hello_impl() {
  for (int i = 0; i < N; i++)
    printf("Hello world\n");
}

template __global__ void hello_impl<5>();

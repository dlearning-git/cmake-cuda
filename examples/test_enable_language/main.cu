#include <stdio.h>

__device__ void hello(int N) {
  for (int i = 0; i < N; ++i)
    printf("Hello World\n");
}

__global__ void test(int N) {
  hello(N);
}

int main(int argc, char** argv) {
  test<<<1, 1>>>(10);
  cudaDeviceSynchronize();
  return 0;
}

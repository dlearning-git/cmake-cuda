#include <stdio.h>

__device__ int add(int a, int b);

__global__ void test(int a, int b) {
  int result = add(a, b);
  printf("%d + %d = %d\n", a, b, result);
}

int main(int argc, char** argv) {
  test<<<1, 1>>>(10, 20);
  cudaDeviceSynchronize();
  return 0;
}

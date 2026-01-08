#include <stdio.h>

__global__ void hello() {
  printf("Hello World\n");
}

int main(int argc, char** argv) {
  hello<<<1, 1>>>();
  cudaDeviceSynchronize();
  return 0;
}

#include "math_impl.cuh"
#include <cstdio>

__global__ void device_add(int *addr, int a, int b) {
  int tmp = add_impl(a, b);
  printf("Add from device: %d + %d = %d\n", a, b, tmp);
  *addr = tmp;
}

__global__ void device_sub(int *addr, int a, int b) {
  int tmp = sub_impl(a, b);
  printf("Sub from device: %d - %d = %d\n", a, b, tmp);
  *addr = tmp;
}

int add(int a, int b) {
  int *addr;
  cudaMalloc(&addr, sizeof(int));
  device_add<<<1, 1>>>(addr, a, b);
  cudaDeviceSynchronize();

  int result;
  cudaMemcpy(&result, addr, sizeof(int), cudaMemcpyDeviceToHost);
  return result;
}

int sub(int a, int b) {
  int *addr;
  cudaMalloc(&addr, sizeof(int));
  device_sub<<<1, 1>>>(addr, a, b);
  cudaDeviceSynchronize();

  int result;
  cudaMemcpy(&result, addr, sizeof(int), cudaMemcpyDeviceToHost);
  return result;
}

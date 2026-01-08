#include <iostream>

#include "device_math.h"

using MathType = int(*)(int, int);

void mathHelper(int a, int b, MathType func) {
  int result = func(a, b);
  std::cout << "Result form host: " << result << std::endl;
}

int main() {
  mathHelper(10, 20, add);
  mathHelper(200 ,100, sub);
}

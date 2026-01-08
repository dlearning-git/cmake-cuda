template <int N>
__global__ void hello_impl();

template<int N>
void hello() {
  hello_impl<N><<<1, 1>>>();
}

template void hello<2>();
template void hello<5>();

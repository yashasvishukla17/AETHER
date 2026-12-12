#include <cuda_runtime.h>
#include <iostream>

int main()
{
    cudaDeviceProp gpu{};
    cudaError_t status = cudaGetDeviceProperties(&gpu, 0);

    if (status != cudaSuccess) {
        std::cerr << "GPU query failed: " << cudaGetErrorString(status) << '\n';
        return 1;
    }

    std::cout << "GPU: " << gpu.name << '\n';
    std::cout << "Compute capability: " << gpu.major << '.' << gpu.minor << '\n';
    return 0;
}
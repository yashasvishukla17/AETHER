#include <cuda_runtime.h>
#include <iostream>

__global__ void add(int a, int b, int* result)
{
    *result = a + b;
}

bool check(cudaError_t status, const char* operation)
{
    if (status == cudaSuccess) {
        return true;
    }

    std::cerr << operation << " failed: "
              << cudaGetErrorString(status) << '\n';
    return false;
}

int main()
{
    int* gpuResult = nullptr;
    int cpuResult = 0;

    if (!check(cudaMalloc(&gpuResult, sizeof(int)), "Allocate GPU memory")) {
        return 1;
    }

    add<<<1, 1>>>(2, 3, gpuResult);

    bool ok = check(cudaGetLastError(), "Launch kernel")
           && check(cudaDeviceSynchronize(), "Run kernel")
           && check(cudaMemcpy(&cpuResult, gpuResult, sizeof(int),
                               cudaMemcpyDeviceToHost), "Copy answer to CPU");

    bool freed = check(cudaFree(gpuResult), "Free GPU memory");
    if (!ok || !freed) {
        return 1;
    }

    if (cpuResult != 5) {
        std::cerr << "FAIL: expected 5, got " << cpuResult << '\n';
        return 1;
    }

    std::cout << "PASS: GPU calculated 2 + 3 = " << cpuResult << '\n';
    return 0;
}
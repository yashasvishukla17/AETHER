cmake_minimum_required(VERSION 3.24)
project(AETHER LANGUAGES CXX CUDA)

add_executable(device_query src/device_query.cu)
add_executable(smoke_test src/smoke_test.cu)

enable_testing()
add_test(NAME gpu_addition COMMAND smoke_test)
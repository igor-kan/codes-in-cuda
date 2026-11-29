#include "interface.cuh"

namespace cu_crc32_bitwise_checksum_d62 {

KernelStatus sync_stream_checked(cudaStream_t stream) {
    cudaError_t err = cudaStreamSynchronize(stream);
    if (err != cudaSuccess) {
        return KernelStatus::LaunchError;
    }
    return KernelStatus::Ok;
}

} // namespace cu_crc32_bitwise_checksum_d62

#include "interface.cuh"

namespace cu_hsv_to_rgb_convert_d72 {

KernelStatus sync_stream_checked(cudaStream_t stream) {
    cudaError_t err = cudaStreamSynchronize(stream);
    if (err != cudaSuccess) {
        return KernelStatus::LaunchError;
    }
    return KernelStatus::Ok;
}

} // namespace cu_hsv_to_rgb_convert_d72

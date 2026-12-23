#include "interface.cuh"

namespace cu_trilinear_interpolate_3d_d73 {

KernelStatus sync_stream_checked(cudaStream_t stream) {
    cudaError_t err = cudaStreamSynchronize(stream);
    if (err != cudaSuccess) {
        return KernelStatus::LaunchError;
    }
    return KernelStatus::Ok;
}

} // namespace cu_trilinear_interpolate_3d_d73

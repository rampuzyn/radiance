export ROCM_PATH=/opt/rocm
export HIP_PATH=/opt/rocm
cd /mnt/SSD/Downloads/AI/radiance
cmake -S . -B build -G Ninja \
  -DCMAKE_CXX_COMPILER=/usr/bin/g++ \
  -DCMAKE_HIP_COMPILER=/opt/rocm/lib/llvm/bin/clang++ \
  -DCMAKE_HIP_ARCHITECTURES=gfx1030 \
  -DCMAKE_HIP_PLATFORM=amd \
  -DRAD_GPU_TARGETS=gfx1030 \
  -DRAD_HIPCC=/opt/rocm/bin/hipcc \
  -DRAD_HIP_RUNTIME=/opt/rocm/lib/libamdhip64.so \
  -DRAD_HIP_RPATH=ON \
  -DRAD_WITH_HIP=ON
  grep -E '^(CMAKE_CXX_COMPILER|CMAKE_HIP_COMPILER|CMAKE_HIP_ARCHITECTURES|CMAKE_HIP_PLATFORM|RAD_GPU_TARGETS|RAD_HIPCC|RAD_HIP_RUNTIME|RAD_HIP_RPATH|RAD_WITH_HIP):' build/CMakeCache.txt
  cmake --build build --parallel 16

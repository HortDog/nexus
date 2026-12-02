# The CUDA environment the aero fork's Phase 0 was run in (Fedora toolbox, RTX 4060 Ti, driver 620.73.04).
# The toolkit is NVIDIA's CUDA 13.5 redistributables unpacked into ~/.local/cuda-13.5 (no root):
# cuda_nvcc, cuda_crt, cuda_cudart, cccl, libnvvm, libnvjitlink, cuda_nvrtc, libnvptxcompiler,
# cuda_profiler_api, cuda_nvml_dev, cuda_culibos, from
# https://developer.download.nvidia.com/compute/cuda/redist/redistrib_13.5.0.json (sha256 checked).
# Then: rustup toolchain install nightly-2026-04-03 -c rust-src -c rustc-dev -c llvm-tools;
#       cargo +nightly-2026-04-03 install --git https://github.com/NVlabs/cuda-oxide.git --rev 62472763 cargo-oxide
#       git clone https://github.com/NVlabs/cuda-oxide.git ~/.cargo/cuda-oxide/src (checkout 62472763)
# Build: cargo +nightly-2026-04-03 build --release -p nexus3d --example aero_baseline --features rbd,mpm,cuda-oxide --target-dir target-cuda
export CUDA_HOME=$HOME/.local/cuda-13.5
export CUDA_PATH=$CUDA_HOME
export PATH=$CUDA_HOME/bin:$PATH
export LD_LIBRARY_PATH=$CUDA_HOME/lib:$CUDA_HOME/nvvm/lib64${LD_LIBRARY_PATH:+:$LD_LIBRARY_PATH}
# cudarc 0.19.10 knows CUDA up to 13.4 and panics on 13.5's nvcc: bind 13.4's API (the 13.5 driver runs it).
export CUDARC_CUDA_VERSION=13040

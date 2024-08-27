export LLVMPROJPATH=/llvm/llvm-project-10.0.1/build
export LLVM_DIR=$LLVMPROJPATH/lib/cmake/llvm/
export PATH=$LLVMPROJPATH/bin:$PATH
export LD_LIBRARY_PATH=$LLVMPROJPATH/lib:$LD_LIBRARY_PATH  # For Linux
export CMAKE_PREFIX_PATH=$LLVMPROJPATH:$CMAKE_PREFIX_PATH

mkdir -p build && cd build;
cmake .. && make -j $(nproc)
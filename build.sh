#!/bin/sh

export LLVMPROJPATH=/home/swb/llvm-project/build
export LLVM_DIR=$LLVMPROJPATH/lib/cmake/llvm/
export PATH=$LLVMPROJPATH/bin:$PATH
export LD_LIBRARY_PATH=$LLVMPROJPATH/lib:$LD_LIBRARY_PATH 
export CMAKE_PREFIX_PATH=$LLVMPROJPATH:$CMAKE_PREFIX_PATH

mkdir -p build && cd build;
cmake .. && make -j $(nproc)

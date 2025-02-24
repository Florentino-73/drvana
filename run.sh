#!/bin/sh

export LLVMPROJPATH=/home/swb/llvm-project/build
export LLVM_DIR=$LLVMPROJPATH/lib/cmake/llvm/
export PATH=$LLVMPROJPATH/bin:$PATH
export LD_LIBRARY_PATH=$LLVMPROJPATH/lib:$LD_LIBRARY_PATH
export CMAKE_PREFIX_PATH=$LLVMPROJPATH:$CMAKE_PREFIX_PATH

LLVM_OPT="opt"
BASE_DIR="/home/swb/drvana"
DRVANA="${BASE_DIR}/build/libdrvana.so"
DRV_DIR="${BASE_DIR}/drivers"
 
# driver bitcode file 
# DRIVER_BC="${DRV_DIR}/demodrv/demo_drv.ko.bc"
# DRIVER_BC="${DRV_DIR}/dm-zero/dm-zero_drv.ko.bc"

DRIVER_BC="${BASE_DIR}/test/test.bc"
# DRIVER_BC="${BASE_DIR}/test/demo.bc"

make -j $(nproc)

# DO NOT add -f option!
${LLVM_OPT} -load ${DRVANA} -drvana < ${DRIVER_BC}

export LLVMPROJPATH=/llvm/llvm-project-10.0.1/build
export LLVM_DIR=$LLVMPROJPATH/lib/cmake/llvm/
export PATH=$LLVMPROJPATH/bin:$PATH
export LD_LIBRARY_PATH=$LLVMPROJPATH/lib:$LD_LIBRARY_PATH  # For Linux
export CMAKE_PREFIX_PATH=$LLVMPROJPATH:$CMAKE_PREFIX_PATH

LLVM_OPT="opt"

BASE_DIR="/llvm/drvana"
DRVANA="${BASE_DIR}/drvana/build/libdrvana.so"
DRV_DIR="${BASE_DIR}/drivers"
# DRIVER_BC="${DRV_DIR}/helloworld/hw.ko.bc"
DRIVER_BC="${DRV_DIR}/demo_driver/demodrv.ko.bc"
# DRIVER_BC="${BASE_DIR}/drvana-test/driver/demo_driver/demo_driver.ko.bc"
# DRIVER_BC="${BASE_DIR}/drvana-test/driver/mxc_mma8451/mxc_mma8451.ko.bc"

${LLVM_OPT} -load ${DRVANA} -drvana < ${DRIVER_BC}

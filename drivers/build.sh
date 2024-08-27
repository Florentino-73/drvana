#!/bin/sh

# set driver module name
export MOD_NAME=demo_drv

# set environment variables
export LINUX_BUILD=/home/swb/ldr-linux
export LLVMPROJPATH=/home/swb/llvm-project/build
export LLVM_DIR=$LLVMPROJPATH/lib/cmake/llvm
export LLVM_GCC_TOOLCHAIN=/llvm/toolchains/gcc-linaro-11.3.1-arm-linux-gnueabihf
export PATH=$LLVM_GCC_TOOLCHAIN/bin:$LLVMPROJPATH/bin:$PATH

# set wllvm and cross-compile
export LLVM_COMPILER=clang
export CC=wllvm
export ARCH=arm
export CROSS_COMPILE=arm-linux-gnueabihf-

# Specify the objcopy tool
export BINUTILS_TARGET_PREFIX=arm-linux-gnueabihf

make all
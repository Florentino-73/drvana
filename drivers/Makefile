ifneq ($(KERNELRELEASE),) 
# kbuild part of Makefile
obj-m := $(MOD_NAME).o
$(MOD_NAME)-objs := demo_driver.o

else 
# Normal Makefile
KDIR ?= $(LINUX_BUILD) 
CFLAGS := "-w -g -O1"

# Default target: Build the module
all:
	@echo "Building the module..."
	@make ARCH=$(ARCH) \
	      CROSS_COMPILE=$(CROSS_COMPILE) \
	      CFLAGS_MODULE=$(CFLAGS) \
	      CC=$(CC) -C $(KDIR) M=$$PWD

	@echo "Extracting LLVM bitcode from the module..."
	@extract-bc $(MOD_NAME).ko

	@echo "Generating LLVM IR from the bitcode..."
	@llvm-dis $(MOD_NAME).ko.bc -o $(MOD_NAME).ko.ll

# Clean target: Remove generated files
clean:
	@echo "Cleaning up generated files..."
	@rm -rf *.o .*.o.d .*.bc .*.cmd *.ko *.a *.mod \
	       *.ko.bc *.ko.ll *.mod.c modules.order \
	       Module.symvers .tmp_versions

endif

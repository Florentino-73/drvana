#include <stdio.h>
#include <stdlib.h>

#define DEVICE_NAME "demo_driver"

struct device_regs {
  char *reg_char_ptr1;
  char *reg_char_ptr2;
  int *reg_int_ptr1;
  int *reg_int_ptr2;
  void *reg_void_ptr1;
  void *reg_void_ptr2;
};

struct device_wrapper {
  int a;
  int b;
  struct device_regs regs;  
};

struct device_wrapper dev_wrapper;

void init_device_wrapper() 
{
  dev_wrapper.a = 1;
  dev_wrapper.b = 2;
  dev_wrapper.regs.reg_char_ptr1 = malloc(sizeof(char));
  dev_wrapper.regs.reg_int_ptr1 = malloc(sizeof(int));
  dev_wrapper.regs.reg_int_ptr2 = malloc(sizeof(int));

  if (!dev_wrapper.regs.reg_char_ptr1 || !dev_wrapper.regs.reg_int_ptr1) 
  {
    printf("Memory allocation failed!\n");
    exit(-1);
  }

  *dev_wrapper.regs.reg_char_ptr1 = 0x01;  
  *dev_wrapper.regs.reg_int_ptr1 = 0x1234;
  *dev_wrapper.regs.reg_int_ptr2 = 0x5678;
}

void print_device_values() 
{
  printf("a = %d, b = %d.\n", dev_wrapper.a, dev_wrapper.b);
  printf("Reg_char_ptr1 = %d\n", *dev_wrapper.regs.reg_char_ptr1);
  printf("Reg_int_ptr1 = %d\n", *dev_wrapper.regs.reg_int_ptr1);
  printf("Reg_int_ptr2 = %d\n", *dev_wrapper.regs.reg_int_ptr2);
}

void modify_device_wrapper(int new_a, int new_b) 
{
  dev_wrapper.a = new_a;
  dev_wrapper.b = new_b;
}

void modify_device_registers(char new_char_value, int new_int_value) 
{
  *dev_wrapper.regs.reg_char_ptr1 = new_char_value;
  *dev_wrapper.regs.reg_int_ptr1 = new_int_value;
}

void free_device_resources() 
{
  free(dev_wrapper.regs.reg_char_ptr1);
  free(dev_wrapper.regs.reg_int_ptr1);
  free(dev_wrapper.regs.reg_int_ptr2);
}

int main() 
{
  printf("Initializing device: %s\n", DEVICE_NAME);

  init_device_wrapper();  
  print_device_values();  
  
  int temp_value = 0x9999;
  *dev_wrapper.regs.reg_int_ptr2 = temp_value;  

  modify_device_wrapper(10, 20); 
  printf("\nAfter modifying dev_wrapper:\n");
  print_device_values();  

  modify_device_registers(0x05, 0x5678);  
  printf("\nAfter modifying registers:\n");
  print_device_values(); 

  free_device_resources(); 

  printf("Device uninitialized.\n");

  return 0;
}

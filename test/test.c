#include <stdio.h>
#include <stdlib.h>

struct alias
{
  int *alias_test;
}alias;

int main()
{
  alias.alias_test = malloc(sizeof(int));
  *alias.alias_test = 1;

  int tmp = 9;
  alias.alias_test = &tmp;

  int *alias_test_a = malloc(sizeof(int));
  int *alias_test_b = malloc(sizeof(int));

  *alias_test_a = 9;
  *alias_test_b = 19;
  
  alias.alias_test = alias_test_a;
  alias_test_b = alias_test_a;
  
  printf("test %d %d", *alias_test_a, *alias_test_b);
    
  return 0;
}
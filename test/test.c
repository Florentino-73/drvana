#include <stdio.h>

void swap(char **p, char **q)
{
  char* t = *p; 
  *p = *q; 
  *q = t;
}

void func(char **p, char **q)
{
  *q = *p;  
  **p = 'A'; 
}

int main()
{
    char a1, b1; 
    char *a = &a1;
    char *b = &b1;
    
    a1 = 'X';
    b1 = 'Y';
    
    swap(&a, &b);

    printf("After swap, a points to: %c\n", *a);
    printf("After swap, b points to: %c\n", *b);

    func(&a, &b);
    
    printf("After func, a points to: %c\n", *a);
    printf("After func, b points to: %c\n", *b);
    
    return 0;
}

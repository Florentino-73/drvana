#include <stdio.h>

struct st
{
  char f1;
  char f2;
};
typedef struct st ST;

void swap(char **p, char **q)
{
  char* t = *p;
  *p = *q;
  *q = t;
}

int main()
{
  char a1; ST st;
  char *a = &a1;
  char *b = &(st.f2);
  swap(&a,&b);
}

#include <stdio.h>
#include <stdlib.h>

struct alias
{
  int *field;
}
struct alias *alias;

static struct imx_thermal_data *imx_thermal_data;

int main()
{
  struct imx_thermal_data *data;
  imx_thermal_data = data;
  
  return 0;
}